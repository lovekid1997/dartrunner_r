//! Where generated code can import a type from: the libraries that export it, in
//! the order of `Resolver.libraries`.

use serde::{Deserialize, Serialize};

use crate::graph::Exporters;

/// An element, to find the libraries that export it.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct Element {
    /// The path of its library, or the URI of a library of the SDK.
    pub library: String,
    pub name: String,
}

/// The public libraries of the SDK that export [name] of the library [uri], in
/// the order of `Resolver.libraries`. `dart:core` never counts.
fn sdk_libraries<'u>(uri: &'u str, name: &str) -> Vec<&'u str> {
    match (uri, name) {
        ("dart:core", _) => Vec::new(),
        ("dart:_internal", "BytesBuilder") => vec!["dart:io", "dart:typed_data"],
        ("dart:_internal", "HttpStatus") => vec!["dart:html", "dart:io"],
        ("dart:_internal", "DoubleLinkedQueueEntry") => vec!["dart:collection"],
        ("dart:_http", _) => vec!["dart:io"],
        ("dart:math", "Point" | "Rectangle") => vec!["dart:html", "dart:math"],
        ("dart:js_util", "NullRejectionException") => vec!["dart:js_interop", "dart:js_util"],
        _ if uri.starts_with("dart:_") => Vec::new(),
        _ => vec![uri],
    }
}

/// Finds the imports for the elements of one library.
pub struct Importer<'i> {
    pub exporters: Exporters<'i>,
    pub root: &'i str,
    pub package: &'i str,
}

/// `asset:` for a file of the package that is not in `lib`.
fn asset_uri(uri: &str, root: &str, package: &str) -> String {
    let path = uri.strip_prefix("file://").unwrap_or(uri);
    match path.strip_prefix(root) {
        Some(path) => format!("asset:{package}{path}"),
        None => uri.to_owned(),
    }
}

impl Importer<'_> {
    /// The URIs of all libraries that export [element].
    pub fn imports(&self, element: &Element) -> Vec<String> {
        let Element { library, name } = element;
        if name.starts_with('_') {
            return Vec::new();
        }
        let mut declaring = vec![library.as_str()];
        let mut out = Vec::new();
        if library.starts_with("dart:") {
            let public = sdk_libraries(library, name);
            out.extend(public.iter().map(|&l| l.to_owned()));
            declaring.extend(public);
        }
        let exporters = self.exporters.of(&declaring, name).into_iter();
        out.extend(exporters.map(|uri| asset_uri(uri, self.root, self.package)));
        out
    }
}
