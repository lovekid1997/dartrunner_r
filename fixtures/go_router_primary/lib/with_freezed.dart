import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';

part 'with_freezed.freezed.dart';
part 'with_freezed.g.dart';

/// `toJson` is only in the output of freezed, which must run before.
@freezed
abstract class Search with _$Search {
  const factory Search({required String text, int? page}) = _Search;

  factory Search.fromJson(Map<String, dynamic> json) => _$SearchFromJson(json);
}

@TypedGoRoute<SearchRoute>(path: '/search')
class SearchRoute extends GoRouteData with $SearchRoute {
  const SearchRoute({required this.search, this.others = const []});
  final Search search;
  final List<Search> others;
}
