import 'package:retrofit/retrofit.dart';

class Lookup extends GET {
  const Lookup(String path) : super(path);
}

const lookup = Lookup('/top');

const kind = 'json';

enum Shade { light, dark }

enum Tone {
  soft;

  Map<String, dynamic> toJson() => {};
}

enum Parsed {
  yes;

  factory Parsed.fromJson(Object? json) => yes;
}

class Entry {
  Entry();
  factory Entry.fromJson(Map<String, dynamic> json) => Entry();
  Map<String, dynamic> toJson() => {};
}

class Mappable {
  Map<String, dynamic> toMap() => {};
  Map<String, dynamic> toJson() => {};
}

class Empty {}

class Remote {
  Map<String, dynamic> toJson() => {};
}

class Holder<T> {
  Holder();
  factory Holder.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      Holder();
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => {};
}

Map<String, dynamic> serializeEntry(Entry value) => {};
List<Map<String, dynamic>> serializeEntryList(List<Entry> values) => [];
Map<String, dynamic> serializeEmpty(Remote value) => {};
