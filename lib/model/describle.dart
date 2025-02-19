class Describle {
  String id;
  String? title;
  String? description;
  String? location;

  Describle({
    required this.id,
    this.title,
    this.description,
    this.location,
  });

  static Describle fromJson(Map<String, dynamic> json) => Describle(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      location: json['location']);

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'location': location
      };
}
