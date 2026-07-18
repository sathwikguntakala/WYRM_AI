import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceService {
  VoiceService._();

  static final SpeechToText _speech = SpeechToText();
  static final FlutterTts _tts = FlutterTts();

  static bool get isListening => _speech.isListening;

  static Future<bool> initialize() async {
    return await _speech.initialize();
  }

  static Future<void> startListening({
    required Function(String text) onResult,
  }) async {
    final available = await _speech.initialize();

    if (!available) return;

    await _speech.listen(
      onResult: (result) {
        onResult(result.recognizedWords);
      },
      listenMode: ListenMode.confirmation,
      partialResults: true,
    );
  }

  static Future<void> stopListening() async {
    if (_speech.isListening) {
      await _speech.stop();
    }
  }

  static Future<void> speak(String text) async {
    await _tts.stop();
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.speak(text);
  }

  static Future<void> stopSpeaking() async {
    await _tts.stop();
  }
}
