// A subclass of an HTTP method annotation.

import 'package:retrofit/retrofit.dart';

class Lookup extends GET {
  const Lookup(String path) : super(path);
}

const lookup = Lookup('/lookup/top');

const format = 'json';
