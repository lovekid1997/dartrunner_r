//! Code as the analyzer writes it: `AstNode.toSource()`.

use dartr_ast::{
    Ast, ClassDeclaration, FieldDeclaration, FieldFormalParameter, ForEachPartsWithPattern, Id,
    NameWithTypeParameters, NodeId, PrimaryConstructorDeclaration, RecordLiteral,
    RecordLiteralNamedField, RecordTypeAnnotation, SuperFormalParameter, TypeParameterList,
};

use crate::package::Package;

/// The name of a class and its type parameters, also with a primary constructor.
pub fn class_header(
    ast: &Ast,
    class: Id<ClassDeclaration>,
) -> (&str, Option<Id<TypeParameterList>>) {
    let part = ast[class].name_part;
    let (name, types) = if let Some(part) = ast.cast::<NameWithTypeParameters>(part) {
        (ast[part].type_name, ast[part].type_parameters)
    } else if let Some(part) = ast.cast::<PrimaryConstructorDeclaration>(part) {
        (ast[part].type_name, ast[part].type_parameters)
    } else {
        unreachable!("a class has one of two headers")
    };
    (ast.tokens.lexeme(name), types)
}

/// `toSource()` with the mistakes of `ToSourceVisitor` in analyzer 5 and 6:
/// it writes no `covariant` for fields, other modifiers in another order, and
/// no `?` after `this.f()` and `super.f()`.
pub fn to_source(ast: &Ast, node: impl Into<NodeId>) -> String {
    to_source_of(ast, node, false)
}

/// [to_source]. With [is_old], as before analyzer 6.5.0: `for (var(a, b) in c)`.
pub fn to_source_of(ast: &Ast, node: impl Into<NodeId>, is_old: bool) -> String {
    let node = node.into();
    let mut out = dartr_ast::to_source::to_source(ast, node);
    let mut fixes = Vec::new();
    find_fixes(ast, node, is_old, &mut fixes);
    // In the order of the code. None of them is inside of another one.
    let mut from = 0;
    for (wrong, right) in fixes {
        if let Some(at) = out[from..].find(&wrong) {
            let at = from + at;
            out.replace_range(at..at + wrong.len(), &right);
            from = at + right.len();
        }
    }
    out
}

fn find_fixes(ast: &Ast, node: NodeId, is_old: bool, fixes: &mut Vec<(String, String)>) {
    let source = || dartr_ast::to_source::to_source(ast, node);
    if let Some(field) = ast.cast::<FieldDeclaration>(node) {
        let field = &ast[field];
        let keywords = [
            field.abstract_keyword,
            field.augment_keyword,
            field.external_keyword,
            field.static_keyword,
        ];
        if field.covariant_keyword.is_some() || keywords.iter().flatten().count() > 1 {
            let mut right = String::new();
            for &annotation in ast.list(field.metadata) {
                right.push_str(&dartr_ast::to_source::to_source(ast, annotation));
                right.push(' ');
            }
            for keyword in keywords.into_iter().flatten() {
                right.push_str(ast.tokens.lexeme(keyword));
                right.push(' ');
            }
            right.push_str(&dartr_ast::to_source::to_source(ast, field.fields));
            right.push(';');
            fixes.push((source(), right));
            return;
        }
    }
    if ast.is::<FieldFormalParameter>(node) || ast.is::<SuperFormalParameter>(node) {
        let source = source();
        if let Some(right) = source.strip_suffix(")?") {
            fixes.push((source.clone(), format!("{right})")));
        }
        return;
    }
    if is_old && let Some(parts) = ast.cast::<ForEachPartsWithPattern>(node) {
        let parts = &ast[parts];
        let keyword = ast.tokens.lexeme(parts.keyword);
        let pattern = dartr_ast::to_source::to_source(ast, parts.pattern);
        fixes.push((
            format!("{keyword} {pattern} in "),
            format!("{keyword}{pattern} in "),
        ));
    }
    for child in ast.children(node) {
        find_fixes(ast, child, is_old, fixes);
    }
}

/// What the locked analyzer writes.
#[derive(Clone, Copy, Debug, Default)]
pub struct Writes {
    /// Since 13.0.0, the `?` of `this.f()?`.
    pub function_question: bool,
    /// Since 14.7.0, the `const` of a record.
    pub record_const: bool,
    /// Since 14.8.0, the `,` of a record with one positional field.
    pub record_comma: bool,
    /// Since 13.1.0, `covariant` of a field, and `abstract` after `static`.
    pub field_modifiers: bool,
}

impl Writes {
    pub fn of(package: &Package) -> Writes {
        let is_since = |version| !package.is_older("analyzer", version);
        Writes {
            function_question: is_since([13, 0, 0]),
            record_const: is_since([14, 7, 0]),
            record_comma: is_since([14, 8, 0]),
            field_modifiers: is_since([13, 1, 0]),
        }
    }
}

/// [to_source] of the locked analyzer, also of 13 and 14.
pub fn source(ast: &Ast, node: impl Into<NodeId>, writes: Writes) -> String {
    let node = node.into();
    let mut fixes = Vec::new();
    find_new(ast, node, writes, &mut fixes);
    apply(to_source_of(ast, node, false), &fixes)
}

/// [text] with each wrong part replaced, in the order of the code.
fn apply(mut text: String, fixes: &[(String, String)]) -> String {
    let mut from = 0;
    for (wrong, right) in fixes {
        if let Some(at) = text[from..].find(wrong.as_str()) {
            let at = from + at;
            text.replace_range(at..at + wrong.len(), right);
            from = at + right.len();
        }
    }
    text
}

fn find_new(ast: &Ast, node: NodeId, writes: Writes, fixes: &mut Vec<(String, String)>) {
    let is_formal = ast.is::<FieldFormalParameter>(node) || ast.is::<SuperFormalParameter>(node);
    if is_formal && writes.function_question {
        let full = dartr_ast::to_source::to_source(ast, node);
        if let Some(stripped) = full.strip_suffix(")?") {
            fixes.push((format!("{stripped})"), full));
            return;
        }
    }
    if writes.field_modifiers
        && let Some(field) = ast.cast::<FieldDeclaration>(node)
    {
        let field = &ast[field];
        if field.covariant_keyword.is_some() || field.abstract_keyword.is_some() {
            let mut right = String::new();
            for &annotation in ast.list(field.metadata) {
                right.push_str(&dartr_ast::to_source::to_source(ast, annotation));
                right.push(' ');
            }
            let keywords = [
                field.augment_keyword,
                field.external_keyword,
                field.static_keyword,
                field.abstract_keyword,
                field.covariant_keyword,
            ];
            for keyword in keywords.into_iter().flatten() {
                right.push_str(ast.tokens.lexeme(keyword));
                right.push(' ');
            }
            right.push_str(&source(ast, field.fields, writes));
            right.push(';');
            fixes.push((to_source_of(ast, node, false), right));
            return;
        }
    }
    let literal = ast.cast::<RecordLiteral>(node);
    let annotation = ast.cast::<RecordTypeAnnotation>(node);
    if literal.is_none() && annotation.is_none() {
        for child in ast.children(node) {
            find_new(ast, child, writes, fixes);
        }
        return;
    }
    let wrong = dartr_ast::to_source::to_source(ast, node);
    let mut inner = Vec::new();
    for child in ast.children(node) {
        find_new(ast, child, writes, &mut inner);
    }
    let mut right = apply(wrong.clone(), &inner);
    let is_single = match (literal, annotation) {
        (Some(literal), _) => {
            let fields = ast.list(ast[literal].fields);
            fields.len() == 1 && !ast.is::<RecordLiteralNamedField>(fields[0])
        }
        (_, Some(annotation)) => {
            let annotation = &ast[annotation];
            annotation.named_fields.is_none() && ast.list(annotation.positional_fields).len() == 1
        }
        _ => false,
    };
    if is_single
        && writes.record_comma
        && let Some(at) = right.rfind(')')
        && !right[..at].ends_with(',')
    {
        right.insert(at, ',');
    }
    let is_const = literal.is_some_and(|l| ast[l].const_keyword.is_some());
    if is_const && writes.record_const && !right.starts_with("const ") {
        right.insert_str(0, "const ");
    }
    fixes.push((wrong, right));
}
