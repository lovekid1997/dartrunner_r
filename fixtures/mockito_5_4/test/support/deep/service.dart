import '../model.dart';

abstract class Service {
  Model model(Model? other);
  Future<List<Model>> get models;
}
