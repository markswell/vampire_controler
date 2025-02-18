class Describle {
  String? title;
  String? description;
  String? location;

  Describle({
    this.title,
    this.description,
    this.location,
  });

  static Describle fromJson(Map<String, dynamic> json) => Describle(
      title: json['title'],
      description: json['description'],
      location: json['location']);

  Map<String, dynamic> toJson() =>
      {'title': title, 'description': description, 'location': location};
}
