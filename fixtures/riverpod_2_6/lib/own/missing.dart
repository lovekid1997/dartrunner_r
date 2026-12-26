// ignore_for_file: undefined_class
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'missing.g.dart';

@riverpod
int unknownParameter(UnknownParameterRef ref, Missing m, List<Missing> all) => 0;
