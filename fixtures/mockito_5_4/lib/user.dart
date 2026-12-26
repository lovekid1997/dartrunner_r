import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String name,
    int? age,
    @Default(<String>[]) List<String> tags,
  }) = Member;
  const factory User.guest(DateTime since) = Guest;
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Point with _$Point {
  const factory Point(int x, int y) = Position;
}

@JsonSerializable()
class Plain {
  Plain(this.id, this.user);
  final int id;
  final User user;
  Map<String, dynamic> toJson() => _$PlainToJson(this);
}
