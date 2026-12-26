//! The hash of a provider.

use dartr_ast::{Ast, NodeId};
use drr_core::source::{Writes, source};
use sha1::{Digest, Sha1};

/// `computeProviderHash`.
pub fn hash(ast: &Ast, node: impl Into<NodeId>, writes: Writes) -> String {
    let digest = Sha1::digest(source(ast, node, writes).as_bytes());
    digest.iter().map(|b| format!("{b:02x}")).collect()
}
