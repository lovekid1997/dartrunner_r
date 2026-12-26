// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inherit.dart';

// **************************************************************************
// EnviedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/base.env, assets/none.env, assets/child.env
final class _Child {
  static const String text = 'child';

  static const String onlyBase = 'from base';

  static const String mixed = 'base';

  static const String early = 'base and from base';

  static const String late = 'child';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: assets/base.env, assets/child.env, assets/other.env
final class _A implements Both {
  @override
  final String text = 'child';
}

final class _B implements Both {
  @override
  final String text = 'other';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: .hidden/values.env
final class _Hidden {
  static const String text = 'hidden';
}

// coverage:ignore-file
// ignore_for_file: type=lint
// generated_from: ./lib/../assets/other.env
final class _Normalized {
  static const String text = 'other';
}
