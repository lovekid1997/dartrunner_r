import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:mockito/annotations.dart';

@GenerateNiceMocks([
  MockSpec<Directory>(),
  MockSpec<File>(),
  MockSpec<Socket>(),
  MockSpec<HttpClient>(),
  MockSpec<HttpServer>(),
  MockSpec<HttpHeaders>(),
  MockSpec<Process>(),
  MockSpec<StreamSubscription>(),
  MockSpec<StreamController<int>>(),
  MockSpec<Timer>(),
  MockSpec<IOSink>(),
  MockSpec<SendPort>(),
  MockSpec<Sink<List<int>>>(as: #ByteSink),
  MockSpec<Exception>(),
])
class NotMocked {}
