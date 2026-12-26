// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'options.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: config/path.env
final class _ByPath {
  static const String text = 'path';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: config/a.env, config/name.env
final class _ByName {
  static const String text = 'name';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: config/all.env
final class _Empty {
  static const String text = 'all';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: config/path.env, config/all.env
final class _Two implements Several {
  @override
  final String text = 'path';
}

final class _Three implements Several {
  @override
  final String text = 'all';
}
