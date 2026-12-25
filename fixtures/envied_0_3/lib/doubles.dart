import 'package:envied/envied.dart';

part 'doubles.g.dart';

@Envied(path: 'doubles.env')
abstract class Doubles {
  @EnviedField(varName: 'ZERO')
  static const double zero = _Doubles.zero;
  @EnviedField(varName: 'POINT')
  static const double point = _Doubles.point;
  @EnviedField(varName: 'BIG')
  static const double big = _Doubles.big;
  @EnviedField(varName: 'PLUS')
  static const double plus = _Doubles.plus;
  @EnviedField(varName: 'EXP')
  static const double exp = _Doubles.exp;
}
