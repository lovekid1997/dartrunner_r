// Extras and `@PreventNullToAbsent`.

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

import 'kinds.dart';
import 'lookup.dart';
import 'wire.dart';

part 'extras_api.g.dart';

//#if typed_extras
class Traced extends TypedExtras {
  const Traced({
    this.text,
    this.number,
    this.real,
    this.flag,
    this.finish,
    this.list,
    this.map,
    this.set,
    this.marker,
  });

  static const unused = 'static';

  final String? text;
  final int? number;
  final double? real;
  final bool? flag;
  final Finish? finish;
  final List<Object?>? list;
  final Map<Object, Object?>? map;
  final Set<Object>? set;
  final Marker? marker;
}

class Tagged extends TypedExtras {
  const Tagged(this.text, this.other);

  final String text;
  final String other;
}

//#endif
@RestApi()
abstract class Extended {
  @GET('/extra/options')
  Future<void> withOptions(@DioOptions() Options options);

  @GET('/extra/empty')
  @Extra({})
  Future<void> empty();

  @GET('/extra/values')
  @Extra({
    'text': 'a',
    'int': 1,
    'double': 2.5,
    'bool': false,
    'list': <String>[],
    'map': <String, int>{},
    'set': <int>{},
    'finish': Finish.cloth,
    'marker': Marker(),
    'positional': Marker.of(1, label: 'one', tags: ['a', 'b']),
    'nested': Marker.of(2, inner: Marker(), finish: Finish.paper),
    'constant': format,
  })
  Future<void> values();

  @GET('/extra/merged')
  @Extra({'a': 1, 'b': 2})
  @Extra({'a': 3})
  Future<void> merged();

//#if extras_parameter
  @GET('/extra/parameters')
  Future<void> parameters(
    @Extras() Map<String, dynamic> map,
    @Extras() Wire? wire,
  );
//#endif

//#if typed_extras
  @GET('/typed/values')
  @Traced(
    text: 'a',
    number: 1,
    real: 2.0,
    flag: true,
    finish: Finish.cloth,
    list: [1, 'b', Finish.paper],
    map: {'k': 1, 2: 'v'},
    set: {'x', 'y'},
  )
  Future<void> typed();

  @GET('/typed/object')
  @Traced(marker: Marker.of(1, label: 'l'))
  Future<void> typedObject();

  @GET('/typed/merged')
  @Traced(text: 'first', number: 1)
  @Tagged('second', 'o')
  @Extra({'number': 0, 'last': 'x'})
  Future<void> typedMerged();
//#endif

//#if prevent_null
  @GET('/keep/query')
  @PreventNullToAbsent()
  Future<void> keepQuery(@Query('a') String? a, @Header('b') String? b);

  @POST('/keep/field')
  @PreventNullToAbsent()
  Future<void> keepField(@Field() String? a);

  @POST('/keep/body')
  @PreventNullToAbsent()
  Future<void> keepBody(@Body(nullToAbsent: true) Wire body);
//#endif
}
