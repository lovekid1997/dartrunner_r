import 'package:freezed_annotation/freezed_annotation.dart';

part 'freezed_classes.freezed.dart';
part 'freezed_classes.g.dart';

enum Kind { small, large }

@freezed
class User with _$User {
  const factory User({
    required String id,
    @JsonKey(name: 'display_name') String? name,
    @Default(0) int age,
    @Default(<String>[]) List<String> tags,
    @Default(Kind.small) Kind kind,
    Map<String, int>? scores,
    @JsonKey(ignore: true) int? local,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Shape with _$Shape {
  @JsonSerializable(explicitToJson: true, fieldRename: FieldRename.snake)
  const factory Shape.circle(double theRadius, User? owner) = Circle;
  const factory Shape.square(double side, List<User> users) = Square;

  factory Shape.fromJson(Map<String, dynamic> json) => _$ShapeFromJson(json);
}

@Freezed(genericArgumentFactories: true)
class Page<T> with _$Page<T> {
  const factory Page(List<T> items, {int? next}) = _Page<T>;

  factory Page.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$PageFromJson(json, fromJsonT);
}
