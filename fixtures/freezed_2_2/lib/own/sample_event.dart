part of 'sample_bloc.dart';

@freezed
class SampleEvent with _$SampleEvent {
  const factory SampleEvent.started() = _Started;
  const factory SampleEvent.selected(Animal animal, {int? index}) = _Selected;
  const factory SampleEvent.renamed(String name, [@Default('x') String alias]) =
      _Renamed;
  const factory SampleEvent.submitted({
    required Callback onDone,
    required void Function(int code, {String? reason}) onError,
    Transform<String, int>? transform,
  }) = Submitted;
}
