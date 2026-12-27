//! freezed 3. Since 3.0.0, a class can also have its own constructors and
//! fields, the generated class has no private constructor any more, and the
//! output is not formatted. So this does not share the code for freezed 2.
//!
//! The modules name the source of 3.0.0; what later releases do differently is
//! marked where it happens. The releases 3.2.x only follow the analyzer.
//! 4.0.0 writes types from the elements (`toCode` of `analyzer_buffer`).

mod copy_with;
mod model;
mod parse;
mod patterns;
mod templates;

use anyhow::{Result, ensure};
use drr_core::constants::Constants;
use drr_core::generator::Input;
use drr_core::output;

use crate::parse::Parser;
use crate::{Config, HEADER, Version};

pub fn generate(
    input: &Input<'_, '_>,
    constants: &Constants<'_>,
    config: &Config,
) -> Result<Option<String>> {
    let ctx = &constants.ctx();
    let parser = Parser::new(ctx, constants, input.library, config);
    let global = parser.global_data();
    let classes = parser.parse_v3(global)?;
    if classes.is_empty() {
        return Ok(None);
    }
    let mut values = Vec::new();
    // `AnalyzerBuffer.toString`.
    if config.version >= Version::V4_0_0 {
        values.push("// GENERATED CODE - DO NOT MODIFY BY HAND".to_owned());
    }
    if !config.format {
        values.push("// dart format off".to_owned());
    }
    values.push("T _$identity<T>(T value) => value;".to_owned());
    for class in &classes {
        templates::generate_for_data(global, class, &mut values)?;
    }
    if !config.format {
        values.push("// dart format on".to_owned());
    }
    let mut body = String::new();
    for value in values {
        body.push_str(&value);
        body.push('\n');
    }
    // `AnalyzerBuffer.write` takes this as a placeholder, also in user code.
    ensure!(
        config.version < Version::V4_0_0 || !body.contains("#{{"),
        "`#{{{{` in the generated code is not supported"
    );
    let mut header = if config.version >= Version::V3_1_0 {
        let (coverage, rest) = HEADER.split_once('\n').unwrap_or_default();
        let (generated, rest) = rest.split_once('\n').unwrap_or_default();
        format!("{generated}\n{coverage}\n{rest}")
    } else {
        // `_defaultFormatUnit` of source_gen 2.
        format!("// dart format width=80\n{HEADER}")
    };
    if config.version >= Version::V4_0_0 {
        header = header.replace(
            "// ignore_for_file: type=lint\n",
            "// ignore_for_file: type=lint, type=warning, deprecated_member_use, \
             deprecated_member_use_from_same_package\n",
        );
    }
    let source = output::part_file(
        &format!("{header}, unnecessary_question_mark"),
        input.language_override(),
        input.part_of,
        "FreezedGenerator",
        &body,
    );
    output::format(&source, input.release).map(Some)
}
