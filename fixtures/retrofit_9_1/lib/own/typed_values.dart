import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';

part 'typed_values.g.dart';

int top(int value) => value;

class Inner {
  const Inner(this.a, {this.function});
  final int a;
  final int Function(int)? function;
}

class Values extends TypedExtras {
  const Values({this.record, this.function, this.inner, this.list, this.symbol, this.type});
  final (int, {String name})? record;
  final int Function(int)? function;
  final Inner? inner;
  final List<Object>? list;
  final Symbol? symbol;
  final Type? type;
}

@RestApi()
abstract class TypedValues {
  factory TypedValues(Dio dio) = _TypedValues;

  @GET('/a')
  @Values(record: (1, name: 'a'))
  Future<void> record();

  @GET('/a')
  @Values(function: top)
  Future<void> function();

  @GET('/a')
  @Values(inner: Inner(1, function: top), list: [(1, 2), top, 3, Inner(2)])
  Future<void> inner();

  @GET('/a')
  @Values(symbol: #a, type: int)
  Future<void> others();
}
