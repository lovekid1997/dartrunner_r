import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'docs.g.dart';

/// Documented.
@riverpod
int one(Ref ref) => 1;

/// Two lines with [one]
///
/// and `code`.
@riverpod
int family(Ref ref, int a) => 1;

/** Block
 * comment
 */
@riverpod
int block(Ref ref) => 1;

// Not a doc comment.
@riverpod
int plain(Ref ref) => 1;

@riverpod
/// After the annotation.
int after(Ref ref) => 1;

/// On a class.
@riverpod
class Documented extends _$Documented {
  /// On build.
  @override
  int build() => 1;
}

/// A family.
///   Indented.
@riverpod
class DocumentedFamily extends _$DocumentedFamily {
  @override
  int build(int a) => 1;
}
