import 'package:go_router/go_router.dart';

part 'codecs.g.dart';

String encode(String value) => value;
String decode(String value) => value;

const codec = CustomParameterCodec(encode: encode, decode: Codecs.decode);

class Codecs {
  static String encode(String value) => value;
  static String decode(String value) => value;
}

enum Color { red, darkBlue }

@TypedGoRoute<CodecRoute>(path: '/codec/:id/:color/:text')
class CodecRoute extends GoRouteData with $CodecRoute {
  const CodecRoute({
    required this.id,
    required this.color,
    required this.text,
    this.number,
    this.withDefault = 'x',
    this.flag = true,
    this.colors = const [],
    required this.names,
    this.other = Color.red,
  });

  @CustomParameterCodec(encode: encode, decode: decode)
  final int id;
  @deprecated
  @codec
  final Color color;
  @CustomParameterCodec(encode: Codecs.encode, decode: Codecs.decode)
  final String text;
  @codec
  final double? number;
  @codec
  final String withDefault;
  @codec
  final bool flag;
  @codec
  final List<Color> colors;
  @codec
  final Set<String> names;
  @codec
  final Color other;
}
