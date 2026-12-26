import '../barrel.dart';
import 'other.dart' as other;

class Inner {
  Mixed mixed() => throw '';
  Dog? get dog => null;
  other.Hidden hidden() => other.Hidden();
  Defaults defaults() => throw '';
}

class Dog {}
