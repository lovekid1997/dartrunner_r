import 'package:go_router/go_router.dart';

part 'iterables.g.dart';

enum Color { red, darkBlue }

extension type Id(int value) {}

@TypedGoRoute<IterablesRoute>(path: '/iterables')
class IterablesRoute extends GoRouteData with $IterablesRoute {
  const IterablesRoute({
    required this.iterableBigInt,
    required this.iterableBool,
    required this.iterableDateTime,
    required this.iterableDouble,
    required this.iterableEnum,
    required this.iterableInt,
    required this.iterableNum,
    required this.iterableString,
    required this.iterableUri,
    required this.iterableNullInt,
    required this.iterableNullEnum,
    required this.iterableNested,
    required this.iterableId,
    this.iterableOrNull,
    this.iterableDefault = const <Color>[],
    required this.listBigInt,
    required this.listBool,
    required this.listDateTime,
    required this.listDouble,
    required this.listEnum,
    required this.listInt,
    required this.listNum,
    required this.listString,
    required this.listUri,
    required this.listNullInt,
    required this.listNullEnum,
    required this.listNested,
    required this.listId,
    this.listOrNull,
    this.listDefault = const <Color>[],
    required this.setBigInt,
    required this.setBool,
    required this.setDateTime,
    required this.setDouble,
    required this.setEnum,
    required this.setInt,
    required this.setNum,
    required this.setString,
    required this.setUri,
    required this.setNullInt,
    required this.setNullEnum,
    required this.setNested,
    required this.setId,
    this.setOrNull,
    this.setDefault = const <Color>{},
  });

  final Iterable<BigInt> iterableBigInt;
  final Iterable<bool> iterableBool;
  final Iterable<DateTime> iterableDateTime;
  final Iterable<double> iterableDouble;
  final Iterable<Color> iterableEnum;
  final Iterable<int> iterableInt;
  final Iterable<num> iterableNum;
  final Iterable<String> iterableString;
  final Iterable<Uri> iterableUri;
  final Iterable<int?> iterableNullInt;
  final Iterable<Color?> iterableNullEnum;
  final Iterable<List<int>> iterableNested;
  final Iterable<Id> iterableId;
  final Iterable<int>? iterableOrNull;
  final Iterable<Color> iterableDefault;
  final List<BigInt> listBigInt;
  final List<bool> listBool;
  final List<DateTime> listDateTime;
  final List<double> listDouble;
  final List<Color> listEnum;
  final List<int> listInt;
  final List<num> listNum;
  final List<String> listString;
  final List<Uri> listUri;
  final List<int?> listNullInt;
  final List<Color?> listNullEnum;
  final List<List<int>> listNested;
  final List<Id> listId;
  final List<int>? listOrNull;
  final List<Color> listDefault;
  final Set<BigInt> setBigInt;
  final Set<bool> setBool;
  final Set<DateTime> setDateTime;
  final Set<double> setDouble;
  final Set<Color> setEnum;
  final Set<int> setInt;
  final Set<num> setNum;
  final Set<String> setString;
  final Set<Uri> setUri;
  final Set<int?> setNullInt;
  final Set<Color?> setNullEnum;
  final Set<List<int>> setNested;
  final Set<Id> setId;
  final Set<int>? setOrNull;
  final Set<Color> setDefault;
}

@TypedGoRoute<OptionalRoute>(path: '/optional')
class OptionalRoute extends GoRouteData with $OptionalRoute {
  OptionalRoute([this.texts = const ['a', 'b'], this.numbers]);

  final List<String> texts;
  final List<num>? numbers;
}
