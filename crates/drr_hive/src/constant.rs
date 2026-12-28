//! `lib/src/type_helper.dart`: a default value as code.

use anyhow::{Result, bail};
use dartr_element::{EId, InterfaceElement};
use dartr_typesystem::TypeExt;
use drr_core::constants::{Constants, Source, Value, class_of};
use drr_core::emit::{double, escape};
use drr_core::revive::revive;

/// The prefix of a class in the library, with a `.`.
pub type Prefix<'p> = &'p dyn Fn(EId<InterfaceElement>) -> String;

#[derive(Clone, Copy)]
pub struct Writer<'c, 'a> {
    pub constants: &'c Constants<'a>,
    /// Before analyzer 10.2, named arguments have the order of the call.
    pub in_order_of_call: bool,
    /// See [revive].
    pub all_units: bool,
}

impl Writer<'_, '_> {
    /// `constantToString`. [source]: the code of the value, when it is known.
    pub fn constant(&self, value: &Value, source: Option<&Source<'_>>) -> Result<String> {
        self.constant_with(value, source, None, &|_| String::new())
    }

    /// `constantToString` of hive_ce_generator. [type_name]: what stands for the
    /// class. The elements of collections have no [prefix], as in the original.
    pub fn constant_with(
        &self,
        value: &Value,
        source: Option<&Source<'_>>,
        type_name: Option<&str>,
        prefix: Prefix<'_>,
    ) -> Result<String> {
        if value.is_null() {
            return Ok("null".to_owned());
        }
        if value.to_symbol_value().is_some() {
            bail!("a `Symbol` must be a literal");
        }
        if let Some(b) = value.to_bool_value() {
            return Ok(b.to_string());
        }
        if let Some(text) = value.to_string_value() {
            return Ok(escape(text));
        }
        if let Some(i) = value.to_int_value() {
            return Ok(i.to_string());
        }
        if let Some(d) = value.to_double_value() {
            return Ok(match d {
                d if d.is_nan() => "double.nan".to_owned(),
                f64::INFINITY => "double.infinity".to_owned(),
                f64::NEG_INFINITY => "double.negativeInfinity".to_owned(),
                d => double(d),
            });
        }
        if let Some(list) = value.to_list_value() {
            let items = self.items(list.iter(), source.and_then(Source::list_values))?;
            return Ok(format!("[{items}]"));
        }
        if let Some(set) = value.to_set_value() {
            let items = self.items(set.iter(), source.and_then(Source::set_values))?;
            return Ok(format!("{{{items}}}"));
        }
        if let Some(map) = value.to_map_value() {
            let sources = source.and_then(Source::map_entries);
            let sources = sources.filter(|s| s.len() == map.len());
            let mut entries = Vec::new();
            for (i, (key, value)) in map.iter().enumerate() {
                let source = sources.as_ref().map(|s| &s[i]);
                entries.push(format!(
                    "{}: {}",
                    self.constant(key, source.map(|s| &s.0))?,
                    self.constant(value, source.map(|s| &s.1))?
                ));
            }
            return Ok(format!("{{{}}}", entries.join(",\n")));
        }
        self.revived(value, source, type_name, prefix)
    }

    fn items<'v>(
        &self,
        values: impl ExactSizeIterator<Item = &'v Value>,
        sources: Option<Vec<Source<'_>>>,
    ) -> Result<String> {
        let sources = sources.filter(|s| s.len() == values.len());
        let item = |(i, v)| self.constant(v, sources.as_ref().map(|s| &s[i]));
        let items = values.enumerate().map(item).collect::<Result<Vec<_>>>()?;
        Ok(items.join(", "))
    }

    /// `revivableToString`.
    fn revived(
        &self,
        value: &Value,
        source: Option<&Source<'_>>,
        type_name: Option<&str>,
        prefix: Prefix<'_>,
    ) -> Result<String> {
        let ctx = self.constants.ctx();
        let revived = revive(self.constants, value, self.all_units)?;
        let qualifier = class_of(&ctx, value).map(prefix).unwrap_or_default();
        let Some(class) = revived.class else {
            return Ok(format!("{qualifier}{}", revived.accessor));
        };
        let sources = source.and_then(Source::arguments).unwrap_or_default();
        let mut positional = sources.iter().filter(|a| a.0.is_none()).map(|a| &a.1);
        let place = |name: &str| sources.iter().position(|a| a.0.as_deref() == Some(name));
        let mut arguments = Vec::new();
        let mut named = Vec::new();
        for (name, value) in &revived.arguments {
            match name {
                None => {
                    arguments.push(self.constant_with(value, positional.next(), None, prefix)?)
                }
                Some(name) => {
                    let place = place(name);
                    let code =
                        self.constant_with(value, place.map(|p| &sources[p].1), None, prefix)?;
                    named.push((place, format!("{name}: {code}")));
                }
            }
        }
        // The value has the order of the declaration.
        if named.len() > 1 && self.in_order_of_call {
            if named.iter().any(|n| n.0.is_none()) {
                bail!("an object with several named arguments must be created in the annotation");
            }
            named.sort_by_key(|n| n.0);
        }
        arguments.extend(named.into_iter().map(|n| n.1));
        let name = match type_name {
            Some(name) => name.to_owned(),
            None => format!(
                "{qualifier}{}",
                ctx.element_name(class.raw()).unwrap_or_default()
            ),
        };
        let constructor = match revived.accessor.as_str() {
            "" => String::new(),
            accessor => format!(".{accessor}"),
        };
        Ok(format!(
            "const {name}{constructor}({})",
            arguments.join(", ")
        ))
    }
}
