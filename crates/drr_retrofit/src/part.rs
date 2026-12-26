//! `@Part`. Ported from `_generateRequestBody` of
//! `retrofit_generator/lib/src/generator.dart`.

use anyhow::{Result, bail};
use dartr_element::TypeId;
use drr_core::constants::{Value, peek_string};
use drr_core::emit::{call, string, string_or_null};

use crate::Version::*;
use crate::body::misses_to_json;
use crate::parse::{Parameter, Parser};
use crate::types::Types;

/// The text of the enum value [name] in a list, since 9.1.8.
fn enum_value(types: Types<'_, '_, '_>, ty: TypeId, name: &str) -> String {
    let member = if types.version < V9_6_0 {
        ".name"
    } else if types.version < V10_1_0 {
        ""
    } else if types.declares_to_json(ty) {
        ".toJson()"
    } else if types.version < V10_2_6 {
        ".name"
    } else {
        ".toString()"
    };
    format!("{name}{member}")
}

/// The text of an enum that is a part.
fn part_enum(types: Types<'_, '_, '_>, ty: TypeId, name: &str) -> String {
    if types.version >= V10_1_0 {
        return enum_value(types, ty, name);
    }
    let member = if types.version < V9_6_0 {
        ".name"
    } else if types.version < V10_0_4 {
        ""
    } else {
        ".toString()"
    };
    if types.version >= V9_2_0 && types.declares_to_json(ty) {
        format!("{name}.toJson() ?? {name}{member}")
    } else {
        format!("{name}{member}")
    }
}

/// Adds [code] below `if (name != null)` when [condition] holds.
fn guarded(condition: bool, name: &str, code: String, blocks: &mut Vec<String>) {
    if condition {
        blocks.push(format!("if ({name} != null) {{"));
        blocks.push(code);
        blocks.push("}".to_owned());
    } else {
        blocks.push(code);
    }
}

/// A map of files that is the only part, since 10.1.3.
pub fn files_of_map(types: Types<'_, '_, '_>, p: &Parameter) -> Option<String> {
    let value = *types.args(p.ty).get(1)?;
    if types.version < V10_1_3 {
        return None;
    }
    let value = if types.is_a(value, "dart:io", "File") {
        "MultipartFile.fromFileSync(value.path, filename: \
         value.path.split(Platform.pathSeparator).last,)"
    } else if types.is_multipart_file(value) {
        "value"
    } else if types.plain(value) == "List<int>" {
        "MultipartFile.fromBytes(value)"
    } else {
        return None;
    };
    let name = &p.name;
    let code =
        format!("{name}.forEach((key, value) {{ _data.files.add(MapEntry(key, {value})); }});\n");
    Some(if types.nullable(p.ty) {
        format!("if ({name} != null) {{ {code} }}")
    } else {
        code
    })
}

/// The statements for the content type and file name of a part that `@PartMap`,
/// the parameter [map], can replace. Returns the names of the variables.
struct Overrides<'p> {
    map: &'p str,
    field: &'p str,
}

impl Overrides<'_> {
    fn entry(&self, name: &str) -> String {
        format!("['{}_{name}'] as String", self.field)
    }

    fn file_name(&self, fallback: Option<&str>) -> String {
        let value = format!("{}?{}?", self.map, self.entry("fileName"));
        match fallback {
            Some(fallback) => {
                format!("final _{}_fileName = ({value}) ?? {fallback};", self.field)
            }
            None => format!("final _{}_fileName = {value};", self.field),
        }
    }

    fn content_type(&self, media_type: Option<&str>) -> String {
        let (map, entry) = (self.map, self.entry("contentType"));
        format!(
            "final {}_{}_contentType = ({map}?{entry}?) != null ? \
             DioMediaType.parse({map}!{entry}) : {};",
            if media_type.is_none() {
                "DioMediaType? "
            } else {
                ""
            },
            self.field,
            media_type.unwrap_or("null"),
        )
    }
}

pub fn generate(
    types: Types<'_, '_, '_>,
    parser: Parser,
    p: &Parameter,
    annotation: &Value,
    overrides: Option<&str>,
    blocks: &mut Vec<String>,
) -> Result<()> {
    types.check_sent(p.ty, true)?;
    let name = &p.name;
    let field = match peek_string(annotation, "name")? {
        Some(field) => field,
        None => peek_string(annotation, "value")?.unwrap_or_else(|| name.clone()),
    };
    let content_type = peek_string(annotation, "contentType")?;
    let file_name = peek_string(annotation, "fileName")?;
    let media = if types.version >= V9_1_9 {
        "DioMediaType"
    } else {
        "MediaType"
    };
    let media_type = content_type
        .as_deref()
        .map(|t| format!("{media}.parse({})", string(t)));
    let content_type_argument = media_type
        .as_deref()
        .map_or_else(String::new, |t| format!("contentType: {t},"));
    let entry = |value: &str| call("MapEntry", &[], &[&string(&field), value], &[]);
    let add_field = |value: &str| format!("_data.fields.add({});", entry(value));
    let add_file = |value: &str| format!("_data.files.add({});", entry(value));
    let overrides = overrides.map(|map| Overrides { map, field: &field });
    let file_name_variable = format!("_{field}_fileName");
    let content_type_variable = format!("_{field}_contentType");
    // A `DateTime` passes the check for `toJson`, but from 8.1.1 the original
    // then writes nothing at all.
    let without_to_json = |ty: TypeId| {
        if types.version >= V8_1_1 && types.is(p.ty, "dart:core", "DateTime") && ty == p.ty {
            return Ok(());
        }
        bail!("toJson() method have to add to {}", types.plain(p.ty))
    };

    if types.is_a(p.ty, "dart:io", "File") {
        let file_name = file_name.as_deref().map_or_else(
            || format!("{name}.path.split(Platform.pathSeparator).last"),
            string,
        );
        if let Some(overrides) = &overrides {
            let code = [
                overrides.file_name(Some(&file_name)),
                overrides.content_type(media_type.as_deref()),
            ];
            let named = [
                ("filename", file_name_variable),
                ("contentType", content_type_variable),
            ];
            let path = format!("{name}.path");
            let file = call("MultipartFile.fromFileSync", &[], &[&path], &named);
            let file = add_file(&file);
            let is_checked = types.nullable(p.ty) || p.is_optional();
            if types.version >= V10_2_8 {
                guarded(is_checked, name, code.join("\n") + &file, blocks);
            } else {
                blocks.extend(code);
                guarded(is_checked, name, file, blocks);
            }
            return Ok(());
        }
        let mut named = vec![("filename", file_name)];
        named.extend(media_type.clone().map(|t| ("contentType", t)));
        let path = format!("{name}.path");
        let file = call("MultipartFile.fromFileSync", &[], &[&path], &named);
        // From 9.1.4 a nullable file has a check of its own.
        let checked = types.version >= V9_1_4 && types.nullable(p.ty);
        if types.version >= V10_1_0 {
            guarded(checked || p.is_optional(), name, add_file(&file), blocks);
            return Ok(());
        }
        if checked {
            blocks.push(format!("if ({name} != null) {{"));
        }
        guarded(p.is_optional(), name, add_file(&file), blocks);
        if checked {
            blocks.push("}".to_owned());
        }
    } else if types.version >= V10_0_1 && types.is_multipart_file(p.ty) {
        let value = if types.version >= V10_1_0 {
            name
        } else {
            &field
        };
        guarded(types.nullable(p.ty), name, add_file(value), blocks);
    } else if types.plain(p.ty) == "List<int>" {
        if let Some(overrides) = &overrides {
            let file_name = file_name.as_deref().map(string);
            blocks.push(overrides.file_name(file_name.as_deref()));
            blocks.push(overrides.content_type(media_type.as_deref()));
            let code = format!(
                "_data.files.add(MapEntry('{field}', MultipartFile.fromBytes({name}, filename: \
                 {file_name_variable}, contentType: {content_type_variable},)));"
            );
            guarded(p.is_optional(), name, code, blocks);
            return Ok(());
        }
        let code = format!(
            "_data.files.add(                  MapEntry(
                '{field}',
                MultipartFile.fromBytes({name},

                filename:{},
                    {content_type_argument}
                    ))
                  );",
            string_or_null(file_name.as_deref())
        );
        guarded(p.is_optional(), name, code, blocks);
    } else if types.is_list(p.ty) {
        let Some(item) = types.first_arg(p.ty) else {
            bail!("a list without a type argument");
        };
        let add_files = |entry: String| {
            format!(
                "_data.files.addAll(                  {name}.map((i) => {entry})\n                  );"
            )
        };
        let item_is_file = if types.version >= V10_0_4 {
            types.is_a(item, "dart:io", "File")
        } else {
            types.is(item, "dart:io", "File")
        };
        if types.plain(item) == "List<int>" {
            if let Some(overrides) = &overrides {
                let file_name = file_name.as_deref().map(string);
                blocks.push(overrides.file_name(file_name.as_deref()));
                blocks.push(overrides.content_type(media_type.as_deref()));
                blocks.push(add_files(format!(
                    "MapEntry('{field}', MultipartFile.fromBytes(i, filename: \
                     {file_name_variable}, contentType: {content_type_variable},))"
                )));
                return Ok(());
            }
            blocks.push(add_files(format!(
                "MapEntry(
                '{field}',
                MultipartFile.fromBytes(i,
                    filename:{},
                    {content_type_argument}
                    ))",
                string_or_null(file_name.as_deref())
            )));
        } else if types.is_basic(item)
            || types.is_map(item)
            || types.is_list(item)
            || types.version >= V9_1_8 && types.is_enum(item)
        {
            let value = if types.is_enum(item) {
                enum_value(types, item, "i")
            } else if !types.is_basic(item) {
                "jsonEncode(i)".to_owned()
            } else if types.version >= V9_1_8 && !types.is(item, "dart:core", "String") {
                "i.toString()".to_owned()
            } else {
                "i".to_owned()
            };
            let dot = if types.nullable(p.ty) { "?" } else { "" };
            blocks.push(format!(
                "            {name}{dot}.forEach((i){{
                  _data.fields.add(MapEntry({},{value}));
                }})
                ;",
                string(&field)
            ));
        } else if item_is_file && let Some(overrides) = &overrides {
            blocks.push(overrides.content_type(media_type.as_deref()));
            let code = add_files(format!(
                "MapEntry('{field}', MultipartFile.fromFileSync(i.path, filename: \
                 i.path.split(Platform.pathSeparator).last, contentType: \
                 {content_type_variable},))"
            ));
            guarded(types.nullable(p.ty), name, code, blocks);
        } else if item_is_file || types.is_multipart_file(item) {
            let code = add_files(if item_is_file {
                format!(
                    "MapEntry(
                '{field}',
                MultipartFile.fromFileSync(i.path,
                    filename: i.path.split(Platform.pathSeparator).last,
                    {content_type_argument}
                    ))"
                )
            } else {
                format!("MapEntry(\n                '{field}',\n                i)")
            });
            guarded(types.nullable(p.ty), name, code, blocks);
        } else if types.is_class(item) {
            if misses_to_json(types, parser, item) {
                without_to_json(item)?;
            } else {
                blocks.push(add_field(&format!("jsonEncode({name})")));
            }
        } else {
            bail!("a part of type {} is not supported", types.plain(p.ty));
        }
    } else if types.is_basic(p.ty) || types.version >= V8_2_0 && types.is_enum(p.ty) {
        let value = if types.is(p.ty, "dart:core", "String") {
            name.clone()
        } else if types.is_enum(p.ty) {
            part_enum(types, p.ty, name)
        } else {
            format!("{name}.toString()")
        };
        guarded(types.nullable(p.ty), name, add_field(&value), blocks);
    } else if types.is_map(p.ty) {
        blocks.push(add_field(&format!("jsonEncode({name})")));
    } else if types.is_class(p.ty) {
        if misses_to_json(types, parser, p.ty) {
            if types.version >= V10_2_1 && types.is(p.ty, "dart:core", "DateTime") {
                let code = add_field(&format!("{name}.toIso8601String()"));
                guarded(types.nullable(p.ty), name, code, blocks);
                return Ok(());
            }
            return without_to_json(p.ty);
        }
        let fallback = if types.nullable(p.ty) {
            " ?? <String,dynamic>{}"
        } else {
            ""
        };
        let json = format!("jsonEncode({name}{fallback})");
        if let Some(overrides) = &overrides {
            blocks.push(overrides.content_type(media_type.as_deref()));
            blocks.push(format!("if ({content_type_variable} != null) {{"));
            let named = [("contentType", content_type_variable)];
            let file = call("MultipartFile.fromString", &[], &[&json], &named);
            guarded(p.is_optional(), name, add_file(&file), blocks);
            blocks.push("} else {".to_owned());
            blocks.push(add_field(&json));
            blocks.push("}".to_owned());
            return Ok(());
        }
        match media_type.filter(|_| types.version >= V8_1_1) {
            Some(media_type) => {
                let file = call(
                    "MultipartFile.fromString",
                    &[],
                    &[&json],
                    &[("contentType", media_type)],
                );
                guarded(p.is_optional(), name, add_file(&file), blocks);
            }
            None => blocks.push(add_field(&json)),
        }
    } else {
        blocks.push(add_field(name));
    }
    Ok(())
}
