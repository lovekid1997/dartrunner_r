//! riverpod_generator 3 and 4, with riverpod_analyzer_utils 1.0.0-dev and
//! analyzer_buffer. The code for a provider is not that of version 2 any more.
//!
//! The modules name the source of 4.0.4.

mod buffer;
mod json;
mod parse;
mod source;
mod templates;

use anyhow::{Result, bail};
use drr_core::constants::Constants;
use drr_core::generator::Input;
use drr_core::output;

use crate::{Behavior, Options, Version};
use buffer::Code;
use parse::Parser;

const HEADER: &str = "// GENERATED CODE - DO NOT MODIFY BY HAND\n";

pub fn generate(
    constants: &Constants<'_>,
    input: &Input<'_, '_>,
    options: &Options,
    behavior: Behavior,
) -> Result<Option<String>> {
    let version = behavior.version;
    let parser = Parser {
        constants,
        code: Code {
            constants,
            library: input.library.element,
            only_names: version < Version::V4_0_2,
            in_order_of_call: behavior.in_order_of_call,
        },
        library: input.library,
        options,
        version,
        reads_all_comments: behavior.reads_all_comments,
        all_parameter_docs: behavior.all_parameter_docs,
        writes: behavior.writes,
    };
    let providers = parser.providers("Riverpod")?;
    if providers.is_empty() {
        return Ok(None);
    }
    let mut out = String::new();
    for provider in &providers {
        templates::write(&mut out, provider, version);
    }
    let main = format!("{HEADER}// ignore_for_file: type=lint, type=warning\n{out}");
    let mut stored = String::new();
    for provider in parser.providers("JsonPersist")? {
        if provider.is_json {
            stored.push_str(&json::notifier(&parser, &provider)?);
        }
    }
    // The original replaces `#{{...}}` in all code, also in comments.
    if main.contains("#{{") || stored.contains("#{{") {
        bail!("`#{{{{` in the code of a provider is not supported");
    }
    let stored = if stored.is_empty() {
        stored
    } else {
        format!("{HEADER}{stored}")
    };
    let sections = [("RiverpodGenerator", main), ("JsonGenerator", stored)];
    let sections: Vec<(&str, &str)> = (sections.iter())
        .map(|(name, code)| (*name, code.trim()))
        .filter(|(_, code)| !code.is_empty())
        .collect();
    let mut resolved = Vec::new();
    for (name, code) in sections {
        resolved.push((name, parser.code.names(code, version >= Version::V4_0_10)?));
    }
    let sections: Vec<(&str, &str)> = resolved.iter().map(|(n, c)| (*n, c.as_str())).collect();
    output::shared_parts(&sections, input.release).map(Some)
}
