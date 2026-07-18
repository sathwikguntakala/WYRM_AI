import 'package:speech_to_text/speech_to_text.dart' as stt;


class SpeechService {

  final stt.SpeechToText _speech =
      stt.SpeechToText();


  bool get isListening =>
      _speech.isListening;



  Future<bool> initialize() async {

    return await _speech.initialize();

  }



  void startListening({
    required Function(String) onResult,
  }) {


    _speech.listen(

      onResult: (result){

        onResult(
          result.recognizedWords,
        );

      },

    );

  }





  void stopListening(){

    _speech.stop();

  }


}