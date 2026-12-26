import 'package:freezed_annotation/freezed_annotation.dart';

part 'mixed.freezed.dart';

/// Only own constructors.
@freezed
class Plain with _$Plain {
  const Plain({required this.a, this.b = 3, this.names = const []});

  /// The first.
  @override
  final int a;
  // Not a doc comment.
  @override
  final int b;
  @override
  @Deprecated('old')
  final List<String> names;
  static int count = 0;
}

@freezed
class Positional with _$Positional {
  Positional(this.a, [this.b, this.c = 1]);
  Positional.named(this.a) : b = null, c = 2;
  @override
  final int a;
  @override
  final int? b;
  @override
  final num c;
}

@freezed
class OnlyPrivate<T extends Object> with _$OnlyPrivate<T> {
  const OnlyPrivate._({required this.value, this.other});
  @override
  final T value;
  @override
  final T? other;
}

@freezed
class NamedOnly with _$NamedOnly {
  NamedOnly.make({required int a}) : a = a;
  @override
  final int a;
}

@freezed
class NoCopy with _$NoCopy {
  NoCopy({int? hidden}) : a = hidden ?? 0;
  @override
  final int a;
}

/// Own constructor with fields, and factories.
@freezed
sealed class Mixed with _$Mixed {
  Mixed._({DateTime? time}) : time = time ?? DateTime(0);

  factory Mixed.one(int a, {DateTime? time}) = MixedOne;
  const factory Mixed.two({required String b, List<int>? list}) = _MixedTwo;

  @override
  final DateTime time;
  int get twice => 2;
}

@freezed
abstract class SuperNamed with _$SuperNamed {
  const SuperNamed._(this.id, {this.tag});
  const factory SuperNamed({required int id, String? tag, @Default(<int>[]) List<int> more}) =
      _SuperNamed;
  @override
  final int id;
  @override
  final String? tag;
}

@freezed
abstract class SuperPositional with _$SuperPositional {
  const SuperPositional._(this.id);
  const factory SuperPositional(int id, String name) = _SuperPositional;
  @override
  final int id;
}

/// A case that is a class of its own.
@freezed
sealed class Ejected with _$Ejected {
  const factory Ejected.a(int x) = EjectedA;
  const factory Ejected.b(int x, String y) = EjectedB;
}

@freezed
class EjectedB with _$EjectedB implements Ejected {
  const EjectedB(this.x, this.y);
  @override
  final int x;
  @override
  final String y;
}

@freezed
sealed class Base<T> with _$Base<T> {
  const Base._();
  const factory Base(T value, Plain plain) = _Base;
}

@freezed
class Child extends Object with _$Child {
  Child({required this.plain, this.other});
  @override
  final Plain plain;
  @override
  final Mixed? other;
}

class Animal {
  const Animal(this.legs);
  final int legs;
  @override
  bool operator ==(Object other) => other is Animal && other.legs == legs;
  @override
  int get hashCode => legs.hashCode;
}

@freezed
class Dog extends Animal with _$Dog {
  const Dog({int legs = 4, this.name}) : super(legs);
  @override
  final String? name;
}

@freezed
abstract class Cat extends Animal with _$Cat {
  const Cat._({int legs = 4}) : super(legs);
  const factory Cat.house({String? name, @Default(4) int legs}) = HouseCat;
  const factory Cat.wild({int? legs, String? name}) = WildCat;
}

@freezed
class Untyped with _$Untyped {
  Untyped({this.a, this.b = 1, required this.f, this.g});
  @override
  final a;
  @override
  final int b;
  @override
  final void Function(int, {String? s}) f;
  @override
  final (int, {String s})? g;
}
