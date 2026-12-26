import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'no_providers.g.dart';

@Riverpod(keepAlive: true)
void Function()? notAFunction;
