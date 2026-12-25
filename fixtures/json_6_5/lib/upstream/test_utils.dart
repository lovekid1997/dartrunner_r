// Stands in for the test utilities of the upstream repository.
import 'package:collection/collection.dart';

bool deepEquals(dynamic a, dynamic b) =>
    const DeepCollectionEquality().equals(a, b);
