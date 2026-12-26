// @dart=3.12

import 'package:freezed_annotation/freezed_annotation.dart';

part 'v4_old_language.freezed.dart';

/// Before language 3.13, a parameter can have `final`.
@freezed
abstract class Keyword with _$Keyword {
  factory Keyword(final int a, {required int b}) = _Keyword;
}

@unfreezed
abstract class Keywords with _$Keywords {
  factory Keywords.one(final int a, int b) = KeywordsOne;
  factory Keywords.two(int a, final int b) = KeywordsTwo;
}
