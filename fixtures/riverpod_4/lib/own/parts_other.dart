part of 'parts.dart';

@riverpod
int inPart(Ref ref, int a) => 1;

@riverpod
class InPart extends _$InPart {
  @override
  Future<int> build() async => 1;
}
