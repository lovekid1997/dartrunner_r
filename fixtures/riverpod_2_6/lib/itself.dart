import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'itself.g.dart';

@Riverpod(dependencies: [fibonacci])
int fibonacci(Ref ref, int n) => n < 2 ? 1 : ref.watch(fibonacciProvider(n - 1));

@Riverpod(keepAlive: true, dependencies: [fibonacci])
int after(Ref ref) => ref.watch(fibonacciProvider(3));

// The argument is of riverpod 3.
// ignore: undefined_named_parameter
@Riverpod(keepAlive: true, retry: noRetry)
int unknownArgument(Ref ref) => 1;

Duration? noRetry(int count, Object error) => null;
