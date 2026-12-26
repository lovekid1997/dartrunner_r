import 'package:meta/meta.dart';
import 'package:mockito_5_9_fixtures/src/model.dart';
import 'package:mockito_5_9_fixtures/src/reached.dart';

import 'b_public.dart';
import 'marker.dart';
import 'proto.dart';
import 'sealed.dart';
import 'z_public.dart';

export 'proto.dart';
export 'sealed.dart';

class Sealed {
  Plain get plain => throw '';
  Plain plainMethod() => throw '';
  OnlyEnum get onlyEnum => throw '';
  ClassFirst get classFirst => throw '';
  Deep deep() => throw '';
  Closed get closed => throw '';
  Mixed get mixed => throw '';
  Constrained get constrained => throw '';
  Picky get picky => throw '';
  Typed<int> get typedInt => throw '';
  Typed<String> get typedString => throw '';
  Empty get empty => throw '';
  Text get text => throw '';
  Plain? get maybe => null;
  Future<Plain> later() => throw '';
  Plain Function() get maker => throw '';
  (Plain, {OnlyEnum other}) pair() => throw '';
  MapEntry<Deep, int> entry() => throw '';
  List<Plain> get list => [];
  set plainSetter(Plain value) {}
}

class Proto {
  Color get color => Color.red;
  Message message() => Message();
  Derived derived() => Derived();
  Future<Message> later() async => Message();
  List<Color> get colors => [];
}

@immutable
class Frozen {
  const Frozen();
  int get size => 0;
}

class Box<T> {
  T get value => throw '';
}

class Models {
  Model get model => Model();
  Other get other => Other();
}

class Holder<S> {
  S get state => throw '';
}

class Late {
  Reached get reached => Reached();
}

class ByFunction extends Holder<void Function(Marker)> implements Late {
  @override
  Reached get reached => Reached();
}

typedef Listener<T> = void Function(T value);

/// A merged signature takes the default values of the method that it can
/// stand for.
abstract class One {
  Future<void> put([int a = 1, String? b = 'one']);
  Object? take({int a = 2, String b = 'one'});
}

abstract class Two {
  Future put([num a = 3, String? b = 'two']);
  dynamic take({num a = 4, String b = 'two'});
}

abstract class Both implements One, Two {}
