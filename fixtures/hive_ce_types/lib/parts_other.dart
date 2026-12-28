part of 'parts.dart';

@HiveType(typeId: 62)
enum SecondEnum {
  @HiveField(0)
  a
}

@HiveType(typeId: 63)
class SecondClass {
  @HiveField(0)
  int? a;
}
