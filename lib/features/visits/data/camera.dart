import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import '../domain/visit.dart';

class Camera {
  final picker = ImagePicker();
  Future<Photos?> pick(bool? camera) async {
    XFile? file;
    if (camera == null) {
      if (!Platform.isAndroid) return null;
      final lost = await picker.retrieveLostData();
      file = lost.files?.firstOrNull;
    } else {
      file = await picker.pickImage(
        source: camera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 1280,
        maxHeight: 1280,
        requestFullMetadata: false,
      );
    }
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    final image = await FlutterImageCompress.compressWithList(
      bytes,
      quality: 80,
      minWidth: 1280,
      minHeight: 1280,
    );
    final thumb = await FlutterImageCompress.compressWithList(
      image,
      minWidth: 144,
      minHeight: 144,
    );
    if (image.isEmpty || thumb.isEmpty) throw const FormatException();
    return (image: image, thumb: thumb);
  }
}
