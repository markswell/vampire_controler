class Attribute {
  String description;
  int value;

  Attribute(this.description, this.value);

  static Attribute fromJson(Map<String, dynamic> json) =>
      Attribute(json['description'], json['value']);

  Map<String, dynamic> toJson() => {'description': description, 'value': value};
}
