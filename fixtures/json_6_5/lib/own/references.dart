import 'package:json_annotation/json_annotation.dart';

part 'references.g.dart';

class Score {
  final int points;
  Score(this.points);
}

class ScoreConverter implements JsonConverter<Score, int> {
  const ScoreConverter();

  @override
  Score fromJson(int json) => Score(json);

  @override
  int toJson(Score object) => object.points;
}

/// Annotated, but without `fromJson` and `toJson` of its own.
@JsonSerializable()
class Bare {
  final int id;
  Bare(this.id);
}

@JsonSerializable(explicitToJson: true)
class UsesBare {
  final Bare one;
  final Bare? other;
  final List<Bare> many;
  UsesBare(this.one, this.other, this.many);
}

@JsonSerializable(explicitToJson: true, anyMap: true)
class UsesBareAnyMap {
  final Bare? one;
  UsesBareAnyMap(this.one);
}

int _length(Map value) => value.length;
int _count(List value) => value.length;

@JsonSerializable()
class Raw {
  @JsonKey(fromJson: _length)
  final int length;
  @JsonKey(fromJson: _count)
  final int count;

  Score _score = Score(0);

  @ScoreConverter()
  Score get score => _score;
  set score(Score value) => _score = value;

  Raw(this.length, this.count);
}

class Base {
  @JsonKey(name: 'base_label')
  final String label;
  final int size;
  Base({this.label = 'none', this.size = 3});
}

@JsonSerializable()
class Derived extends Base {
  @override
  String get label => super.label;

  Derived({super.label, super.size});

  factory Derived.fromJson(Map<String, dynamic> json) =>
      _$DerivedFromJson(json);
  Map<String, dynamic> toJson() => _$DerivedToJson(this);
}

/// No cast is needed for the argument, so the call can be a tear-off.
class Loose {
  Loose.fromJson(Object? json);
  Object? toJson() => null;
}

class Untyped {
  Untyped.fromJson(dynamic json);
  Object? toJson() => null;
}

@JsonSerializable()
class Looses {
  final List<Loose> many;
  final Map<String, Loose> named;
  final List<Untyped> untyped;
  Looses(this.many, this.named, this.untyped);

  factory Looses.fromJson(Map<String, dynamic> json) => _$LoosesFromJson(json);
  Map<String, dynamic> toJson() => _$LoosesToJson(this);
}
