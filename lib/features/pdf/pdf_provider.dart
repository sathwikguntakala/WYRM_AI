import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedPdfProvider = StateProvider<File?>((ref) => null);

final extractedPdfTextProvider = StateProvider<String>((ref) => "");
