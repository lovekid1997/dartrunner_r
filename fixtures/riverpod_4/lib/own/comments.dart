import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'comments.g.dart';

// Not part of the documentation.
/// First line.
/// Second line.
// A comment after it.
@riverpod
int first(
  Ref ref,
  // About a.
  int a,
  /// About b.
  // More about b.
  int b, {
  // About c.
  /// Docs of c.
  required int c,
  /** Block. */
  @deprecated int? d,
}) => 1;

@riverpod
/// After the annotation.
class Second extends _$Second {
  @override
  int build(
    // About a.
    int a,
    /// About b.
    // More about b.
    int b, {
    // About c.
    /// Docs of c.
    required int c,
    /** Block. */
    @deprecated int? d,
  }) => 1;
}

/** Old
 * style. */
@riverpod
class Third extends _$Third {
  @override
  int build(
    /// About a.
    @deprecated
    int a,
  ) => 1;
}

// Only a comment.
@riverpod
int fourth(Ref ref) => 1;
