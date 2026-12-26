//! Code as the analyzer writes it: `AstNode.toSource()`.

use dartr_ast::{
    Ast, FieldDeclaration, FieldFormalParameter, ForEachPartsWithPattern, NodeId,
    SuperFormalParameter,
};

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
