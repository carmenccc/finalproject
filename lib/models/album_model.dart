class Album {
  final int? id;
  final String name;

  Album({
    this.id,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory Album.fromMap(Map<String, dynamic> dbRecord) {
    return Album(
      id: dbRecord['id'],
      name: dbRecord['name'],
    );
  }
}
