import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/speech_service.dart';



final speechServiceProvider =
    Provider(
      (ref)=>SpeechService(),
    );



final isListeningProvider =
    StateProvider<bool>(
      (ref)=>false,
    );


final speechTextProvider =
    StateProvider<String>(
      (ref)=>"",
    );