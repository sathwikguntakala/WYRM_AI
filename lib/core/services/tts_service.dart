import 'package:flutter_tts/flutter_tts.dart';


class TtsService {


  TtsService._();


  static final FlutterTts _tts = FlutterTts();



  // VOICE STATE
  static bool muted = false;




  static Future<void> initialize() async {

    await _tts.setLanguage(
      "en-US",
    );


    await _tts.setSpeechRate(
      0.45,
    );


    await _tts.setVolume(
      1.0,
    );


    await _tts.setPitch(
      1.0,
    );

  }





  static Future<void> speak(String text) async {


    if(text.trim().isEmpty){

      return;

    }



    if(muted){

      return;

    }



    await _tts.stop();



    await _tts.setLanguage(
      "en-US",
    );


    await _tts.setSpeechRate(
      0.45,
    );


    await _tts.speak(
      text,
    );

  }






  static Future<void> stop() async {


    await _tts.stop();


  }






  static void toggleMute(){


    muted = !muted;



    if(muted){

      stop();

    }


  }





  static bool isMuted(){


    return muted;


  }




}