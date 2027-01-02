import 'dart:convert';

import 'package:go_router/go_router.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shared.g.dart';

/// Three generators write to one file.
@JsonSerializable()
class Filter {
  Filter(this.text);
  factory Filter.fromJson(Map<String, dynamic> json) => _$FilterFromJson(json);

  final String text;
  Map<String, dynamic> toJson() => _$FilterToJson(this);
}

@riverpod
int count(Ref ref) => 1;

@TypedGoRoute<FilterRoute>(path: '/filter')
class FilterRoute extends GoRouteData with $FilterRoute {
  const FilterRoute({this.filter});
  final Filter? filter;
}
