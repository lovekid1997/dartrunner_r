import 'package:retrofit/retrofit.dart';

import 'annotation_models.dart';

part 'dates.g.dart';

/// Parts that retrofit_generator accepts from 8.1.1 on.
@RestApi()
abstract class Dates {
  @POST('/p')
  @MultiPart()
  Future<void> times(
    @Part() DateTime time,
    @Part() DateTime? maybe,
    @Part() String text,
  );
  @POST('/p')
  @MultiPart()
  Future<void> typed(
    @Part(contentType: 'application/json') Entry entry,
    @Part(contentType: 'application/json') Entry? maybeEntry, [
    @Part(contentType: 'application/json') Entry? optional,
  ]);
}
