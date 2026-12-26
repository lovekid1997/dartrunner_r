import 'package:retrofit/retrofit.dart';

enum Shade { light, dark }

enum Tone {
  soft;

  String toJson() => name;
}

mixin Jsonable {
  Map<String, dynamic> toJson() => {};
}

enum Inherited with Jsonable { one }

class Entry {
  Entry();
  factory Entry.fromJson(Map<String, dynamic> json) => Entry();
  static Entry fromMap(Map<String, dynamic> map) => Entry();
  Map<String, dynamic> toJson() => {};
  Map<String, dynamic> toMap() => {};
}

class FromText {
  FromText();
  factory FromText.fromJson(String text) => FromText();
  Map<String, dynamic> toJson() => {};
}

class FromNullable {
  FromNullable();
  factory FromNullable.fromJson(Map<String, Object?>? json) => FromNullable();
  Map<String, dynamic> toJson() => {};
}

enum Parsed {
  yes;

  factory Parsed.fromJson(int value) => yes;
}

class OnlyFrom {
  OnlyFrom();
  factory OnlyFrom.fromJson(Map<String, dynamic> json) => OnlyFrom();
}

class Holder<T> {
  Holder();
  factory Holder.fromJson(Map<String, dynamic> json, T Function(Object? json) of) => Holder();
  Map<String, dynamic> toJson(Object? Function(T value) of) => {};
}

class Page<T> {
  Page();
  factory Page.fromJson(Map<String, dynamic> json) => Page();
  Map<String, dynamic> toJson() => {};
}

class Child extends Entry {}

class Plain {}

extension type Id(int value) {}

extension type Name(String value) {
  String toJson() => value;
}

extension type Boxed(Entry value) {}

extension type Numbers(List<int> value) implements List<int> {}

const constantKey = 'constant';

class Lookup extends GET {
  const Lookup(super.path);
}
