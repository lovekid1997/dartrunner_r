import 'package:injectable/injectable.dart';

@Injectable()
class Plain {
  const Plain();
}

@singleton
class PlainUser {
  const PlainUser(this.plain, {required this.other});
  final Plain plain;
  final Plain? other;
}
