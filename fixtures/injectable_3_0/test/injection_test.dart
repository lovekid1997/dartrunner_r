import 'package:injectable/injectable.dart';
import 'package:injectable_3_0_fixtures/small/small.dart';

@InjectableInit(
  generateForDir: ['test', 'lib/small'],
  preferRelativeImports: true,
  asExtension: true,
)
void main() {}

@injectable
class Fake {
  Fake(this.small, this.next, this.missing);
  final Small small;
  final Fake2 next;
  final Smaller missing;
}

// Another order: the original defines none between two folders.
@Injectable(order: 1)
class Fake2 {}
