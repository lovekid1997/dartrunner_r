//! Ported from `lib/src/type_helpers/record_helper.dart`, new in 6.7.0.

use anyhow::Result;
use dartr_element::{TypeId, TypeKind};

use crate::Version;
use crate::helpers::Helper;
use crate::literal::escape;
use crate::types::{Code, if_null};

/// The positional and the named fields of a record.
type Record = (Vec<TypeId>, Vec<(String, TypeId)>);

impl Helper<'_, '_, '_> {
    fn record(&self, t: TypeId) -> Option<Record> {
        let ctx = self.class.types.ctx;
        let TypeKind::Record {
            positional, named, ..
        } = *ctx.ty(t)
        else {
            return None;
        };
        let named = ctx
            .list(named)
            .iter()
            .map(|f| (ctx.name_str(f.name).to_owned(), f.ty))
            .collect();
        Some((ctx.list(positional).to_vec(), named))
    }

    pub(super) fn record_deserialize(
        &self,
        t: TypeId,
        expression: &str,
        default_provided: bool,
    ) -> Result<Option<Code>> {
        let Some((positional, named)) = self.record(t) else {
            return Ok(None);
        };
        const PARAM: &str = "$jsonValue";
        let item = |key: &str, ty: TypeId| -> Result<String> {
            let access = format!("{PARAM}[{}]", escape(key));
            Ok(self.deserialize(ty, &access, None)?.to_string())
        };
        let mut items = Vec::new();
        for (i, &ty) in positional.iter().enumerate() {
            items.push(item(&format!("${}", i + 1), ty)?);
        }
        for (name, ty) in &named {
            items.push(format!("{name}:{}", item(name, *ty)?));
        }
        let is_new = self.class.types.is_6_15();
        if items.is_empty() {
            let empty = Code::Text("()".to_owned());
            return Ok(Some(if is_new {
                Code::default_of(expression, empty)
            } else {
                empty
            }));
        }
        let any_map = self.class.config.any_map;
        // Since 6.15.0 also for a field with a default.
        let nullable = self.class.types.is_nullable(t) || is_new && default_provided;
        let helper = format!(
            "_$recordConvert{}{}",
            if any_map { "Any" } else { "" },
            if nullable { "Nullable" } else { "" }
        );
        let map = if any_map {
            "Map"
        } else {
            "Map<String, dynamic>"
        };
        let mut convert = format!("convert(value as {map})");
        let mut question = "";
        if nullable {
            convert = if_null("value", "null", &convert);
            question = "?";
        }
        self.class.add_member(format!(
            "$Rec{question} {helper}<$Rec>(\n  Object? value,\n  $Rec Function(Map) convert,\n) =>\n  \
             {convert};"
        ));
        let items: String = items.iter().map(|i| format!("{i},")).collect();
        Ok(Some(Code::Text(format!(
            "{helper}(\n  {expression},\n  ({PARAM}) => ({items}),\n)"
        ))))
    }

    pub(super) fn record_serialize(&self, t: TypeId, expression: &str) -> Result<Option<Code>> {
        let Some((positional, named)) = self.record(t) else {
            return Ok(None);
        };
        let types = self.class.types;
        let nullable = types.is_nullable(t);
        // Since 6.15.0 a local variable is promoted.
        let is_local = types.is_6_15() && !expression.contains('.');
        let bang = if nullable && !is_local { "!" } else { "" };
        let item = |key: &str, ty: TypeId| -> Result<String> {
            let access = format!("{expression}{bang}.{key}");
            Ok(format!("{}:{},", escape(key), self.serialize(ty, &access)?))
        };
        let mut items = String::new();
        for (i, &ty) in positional.iter().enumerate() {
            items.push_str(&item(&format!("${}", i + 1), ty)?);
        }
        for (name, ty) in &named {
            items.push_str(&item(name, *ty)?);
        }
        let type_arguments = if types.version >= Version::V6_8_0 {
            "<String, dynamic>"
        } else {
            ""
        };
        let map = format!("{type_arguments}{{{items}}}");
        Ok(Some(Code::Text(if nullable {
            if_null(expression, "null", &map)
        } else {
            map
        })))
    }
}
