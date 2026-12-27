part of 'sample_bloc.dart';

enum Status { idle, busy }

@freezed
class SampleState with _$SampleState {
  const SampleState._();

  /// The only constructor.
  const factory SampleState({
    /// Current status.
    @Default(Status.idle) Status status,
    @Default(<String>[]) List<String> names,
    @Default([]) List<Animal> animals,
    @Default({}) Map<String, List<int>> table,
    @Default({}) Set<int> ids,
    @Default(Duration(seconds: 1)) Duration delay,
    @Default('a (b) [c]') String text,
    shapes.Shape? shape,
    Inner? inner,
    dynamic raw,
    Object? any,
    (int, {String label})? record,
    DateTime? at, // trailing comment
  }) = _SampleState;

  bool get isBusy => status == Status.busy;
}

@freezed
class Inner with _$Inner {
  factory Inner({required int id, Leaf? leaf}) = _Inner;
}

@freezed
class Leaf with _$Leaf {
  const factory Leaf(double value) = _Leaf;
}
