import 'package:retrofit/retrofit.dart';

import 'models.dart';

part 'enum_lists.g.dart';

@RestApi()
abstract class EnumLists {
  @POST('/lists')
  @MultiPart()
  Future<void> lists(
    @Part() List<Shade> h,
    @Part() List<Tone>? i,
  );
}
