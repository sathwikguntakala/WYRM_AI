import 'dart:io';

import 'package:image_picker/image_picker.dart';

class ImageService {
  ImageService._();

  static final ImagePicker _picker = ImagePicker();

  static Future<File?> pickFromGallery() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );

    if (file == null) return null;

    return File(file.path);
  }

  static Future<File?> pickFromCamera() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 90,
    );

    if (file == null) return null;

    return File(file.path);
  }
}
