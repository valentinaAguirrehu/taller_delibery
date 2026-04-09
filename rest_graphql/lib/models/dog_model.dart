class Dog {
  final String id;
  final String name;
  final String description;
  final int minLife;
  final int maxLife;

  Dog({
    required this.id,
    required this.name,
    required this.description,
    required this.minLife,
    required this.maxLife,
  });

  factory Dog.fromJson(Map<String, dynamic> json) {
    final attr = json["attributes"];

    return Dog(
      id: json["id"],
      name: attr["name"],
      description: attr["description"] ?? "No description",
      minLife: attr["life"]["min"] ?? 0,
      maxLife: attr["life"]["max"] ?? 0,
    );
  }
}
