import 'package:hive_ce/hive_ce.dart';

@GenerateAdapters(
  [
    AdapterSpec<A>(ignoredFields: {'skipped', 'missing'}),
    AdapterSpec<B>(),
    AdapterSpec<C>(ignoredFields: {'only'}),
    AdapterSpec<E>(ignoredFields: {'two'}),
  ],
  reservedTypeIds: {11, 12, 14},
  firstTypeId: 10,
)
part 'all.g.dart';

class A {
  A({this.skipped, required this.kept});

  final int? skipped;
  final int kept;
  int? other;
}

class B {
  B([this.a = 1]);
  int a;
}

class C {
  int? only;
}

enum E { one, two, three }
