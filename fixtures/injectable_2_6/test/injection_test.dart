import 'package:injectable/injectable.dart';
import 'package:injectable_2_6_fixtures/small/small.dart';

@InjectableInit(
  generateForDir: ['test', 'lib/small'],
  preferRelativeImports: true,
  includeMicroPackages: false,
  asExtension: true,
  usesNullSafety: false,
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
