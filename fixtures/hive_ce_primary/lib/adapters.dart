import 'package:hive_ce/hive_ce.dart';

part 'adapters.g.dart';

class Person(final String name, {final int age = 1, final Person? friend, int? unused}) {
  String? nick;
}

class Student(super.name, final List<int> grades, {super.age}) extends Person;

enum Kind(final int code) { a(1), b(2) }

@GenerateAdapters([AdapterSpec<Person>(), AdapterSpec<Student>(ignoredFields: {'nick'}), AdapterSpec<Kind>()], firstTypeId: 20)
class Adapters();
