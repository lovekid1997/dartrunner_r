# dartr_format

A copy of `crates/dartr_format` of [dartr](https://github.com/orestesgaolin/dartr)
at revision `f112c9cf`, with its license.

dartr ports a newer dart_style. The generators use dart_style 2, so this copy
differs in `src/short`. First, the default value of a
parameter is outside of the rule for the annotations of the parameter
(`visitDefaultFormalParameter` of dart_style 2.3.6). A default value that needs
several lines does not move the parameter to a line of its own.

Second, `DartFormatter.release` selects the line breaks of dart_style 2.3.0 to 2.3.2:
types with an import prefix, and annotations of parameters. Compared with 2.3.0,
2.3.1, 2.3.2, 2.3.3 and 2.3.7 on 4,335 generated files, there is no difference.

Compared with dart_style 2.3.6 on 42,000 files, one difference is left: the
header of an extension type whose type parameters do not fit on a line. No
generator writes an extension type.
