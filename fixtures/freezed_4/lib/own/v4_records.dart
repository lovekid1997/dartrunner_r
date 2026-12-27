import 'package:freezed_annotation/freezed_annotation.dart';
part 'v4_records.freezed.dart';
part 'v4_records.g.dart';
class Conf { const Conf(this.r, {this.f}); final (int, String) r; final int Function(int)? f; }
int twice(int x) => x * 2;
@freezed
abstract class R with _$R {
  const factory R({
    @Default((1,)) (int,) one,
    @Default((1, 'a')) (int, String) two,
    @Default((a: 1, b: const <int>[1])) ({int a, List<int> b}) named,
    @Default(const (1, 2)) (int, int) withConst,
    @Default([(1,), (2,)]) List<(int,)> list,
    @Default(Conf((1, 'x'), f: twice)) @JsonKey(includeFromJson: false, includeToJson: false) Conf conf,
    @Default({'k': (x: 1)}) Map<String, ({int x})> map,
    @Assert('one != null') int? gone,
  }) = _R;
  factory R.fromJson(Map<String, dynamic> json) => _$RFromJson(json);
}
@freezed
sealed class U<T> with _$U<T> {
  const U._();
  const factory U.a((int,) x, [@Default((1,)) (int,) y]) = Ua<T>;
  const factory U.b({required T value, (int,)? x}) = Ub<T>;
  int get n => 1;
}
