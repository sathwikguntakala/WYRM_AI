import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Currently selected image
final selectedImageProvider = StateProvider<File?>((ref) => null);

/// Whether an image is currently selected
final hasSelectedImageProvider = Provider<bool>((ref) {
  return ref.watch(selectedImageProvider) != null;
});

/// Image file path
final selectedImagePathProvider = Provider<String?>((ref) {
  final image = ref.watch(selectedImageProvider);

  return image?.path;
});
