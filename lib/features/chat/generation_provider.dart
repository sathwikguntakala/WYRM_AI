import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';


/// Controls whether WYRM AI is currently generating
final isGeneratingProvider =
    StateProvider<bool>((ref) => false);


/// Used to stop Gemini streaming generation
final stopGenerationProvider =
    StateProvider<bool>((ref) => false);


/// Stream cancellation controller
final generationCancelProvider =
    StateProvider<StreamController<String>?>(
      (ref) => null,
    );