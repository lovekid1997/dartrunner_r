import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'named_enums.g.dart';

enum Color {
  red(1),
  blue(2);

  const Color(this.number);
  final int number;
  static const favourite = blue;
}

const named = Color.blue;
const again = named;

class Paint extends TypedExtras {
  const Paint({this.color});
  final Color? color;
}

@RestApi()
abstract class NamedEnums {
  factory NamedEnums(Dio dio) = _NamedEnums;

  @GET('/a')
  @Extra({'a': named, 'b': again, 'c': Color.red, 'd': Color.favourite})
  Future<void> extra();

  @GET('/a')
  @Paint(color: named)
  Future<void> typed();

  @GET('/a')
  @Paint(color: Color.favourite)
  Future<void> typedAlias();
}
