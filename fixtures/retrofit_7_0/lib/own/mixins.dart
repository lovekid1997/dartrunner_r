import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'mixins.g.dart';

class Item {
  Item();
  factory Item.fromJson(Map<String, dynamic> json) => Item();
  Map<String, dynamic> toJson() => {};
}

mixin Reads<T> {
  @GET('/one')
  Future<T> one();
  @GET('/all')
  Future<List<T>> all(@Query('like') T? like);
}

mixin Writes<K, V> on Object {
  @PUT('/{key}')
  Future<Map<String, V>> put(@Path() K key, @Body() V value, {@Query('more') List<K>? more});
}

/// The methods of a mixin have the type arguments of the class.
@RestApi()
abstract class Items with Reads<Item>, Writes<int, Item> {
  factory Items(Dio dio) = _Items;
}

@RestApi()
abstract class Names<N> with Reads<String>, Writes<String, List<int>> {
  factory Names(Dio dio) = _Names;
}
