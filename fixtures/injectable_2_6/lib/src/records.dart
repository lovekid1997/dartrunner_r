import 'package:injectable/injectable.dart';

import 'api.dart';

typedef Named2<T> = (T, {int a});

@injectable
class Records {
  Records(this.pair, this.list, this.single, this.named);
  final (int, {Api api, List<int>? ids}) pair;
  final List<(int?, Api)>? list;
  final (Api,)? single;
  final Named2<Api> named;
}
