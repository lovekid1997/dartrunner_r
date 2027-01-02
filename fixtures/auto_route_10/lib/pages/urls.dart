import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

@RoutePage()
class BookPage extends StatelessWidget {
  const BookPage({
    super.key,
    @PathParam('id') required this.bookId,
    @pathParam this.page = 1,
    @PathParam() this.ratio,
    @QueryParam() this.query,
    @QueryParam('q') this.filter = 'all',
    @queryParam this.tags = const [],
    @QueryParam('f') this.flag = false,
    @urlFragment this.fragment,
  });
  final String bookId;
  final int page;
  final double? ratio;
  final String? query;
  final String filter;
  final List<String> tags;
  final bool flag;
  final String? fragment;
}

@RoutePage()
class UnparsablePage extends StatelessWidget {
  const UnparsablePage(this.data, {@PathParam('id') required this.id, @queryParam this.q});
  final Object data;
  final num id;
  final int? q;
}

@RoutePage()
class InheritPage extends StatelessWidget {
  const InheritPage({super.key, @PathParam.inherit('id') required this.id, @inheritPathParam this.other, this.extra});
  final int id;
  final bool? other;
  final String? extra;
}

@RoutePage()
class OnlyInheritPage extends StatelessWidget {
  const OnlyInheritPage({@PathParam.inherit() required this.id});
  final String id;
}

@RoutePage()
class FragmentPage extends StatelessWidget {
  const FragmentPage({@urlFragment this.part, this.x});
  final String? part;
  final int? x;
}

@RoutePage()
class AllTypesPage extends StatelessWidget {
  const AllTypesPage({
    @pathParam required this.a,
    @pathParam this.b,
    @pathParam required this.c,
    @pathParam this.d,
    @pathParam this.e,
    @pathParam required this.f,
    @queryParam this.g,
    @queryParam this.h,
    @queryParam this.i,
  });
  final int a;
  final int? b;
  final bool c;
  final bool? d;
  final num? e;
  final dynamic f;
  final double? g;
  final List<String>? h;
  final Object? i;
}
