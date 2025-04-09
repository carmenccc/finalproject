import 'package:finalproject/models/album_model.dart';

class AlbumDBResult {
  final bool isSuccess;
  final String message;
  List<AlbumModel> albumList;

  AlbumDBResult(
      {required this.isSuccess,
      required this.message,
      required this.albumList});
}
