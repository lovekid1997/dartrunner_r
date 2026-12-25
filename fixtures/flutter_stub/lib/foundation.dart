enum DiagnosticLevel { info }

class DiagnosticsProperty<T> {
  DiagnosticsProperty(this.name, this.value);
  final String name;
  final T value;
}

class DiagnosticPropertiesBuilder {
  final List<DiagnosticsProperty<Object?>> properties = [];
  void add(DiagnosticsProperty<Object?> property) => properties.add(property);
}

mixin DiagnosticableTreeMixin {
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {}
}
