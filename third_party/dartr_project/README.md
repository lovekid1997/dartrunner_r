# dartr_project

A copy of `crates/dartr_project` of [dartr](https://github.com/orestesgaolin/dartr)
at revision `f112c9cf`, with its license, without its programs and tests. All
crates of dartr use this copy: see `[patch]` in the `Cargo.toml` of the
repository.

Changed for Windows. dartr works with posix paths. Here, the path of
`C:\app\a.dart` is `/C:/app/a.dart`, as in the URI `file:///C:/app/a.dart`, so
the code for posix paths needs no change. `paths::from_os` and `paths::to_os`
convert, and `fs.rs` uses them for each access to the file system. On other
systems, they change nothing.
