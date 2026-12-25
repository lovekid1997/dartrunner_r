// Plain classes: no generator touches this library.

class Volume {
  Volume(this.title);

  factory Volume.fromJson(Map<String, dynamic> json) =>
      Volume(json['title'] as String);

  final String title;

  Map<String, dynamic> toJson() => {'title': title};
}
