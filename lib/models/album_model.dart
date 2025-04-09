class AlbumModel {
  final int? id;
  final String name;

  AlbumModel({
    this.id,
    required this.name,
  });

  /// Convert AlbumModel to DB record format
  Map<String, dynamic> toDBRecord() {
    return {
      'albumId': id,
      'name': name,
    };
  }

  /// Convert DB record format to AlbumModel
  /// Call it with: final album = AlbumModel.fromDBRecord(row);
  static AlbumModel fromDBRecord(Map<String, dynamic> map) {
    return AlbumModel(
      id: map['albumId'],
      name: map['name'],
    );
  }
}
