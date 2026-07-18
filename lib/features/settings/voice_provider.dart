import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';


final aiVoiceProvider =
    StateNotifierProvider<VoiceNotifier, bool>(
  (ref) => VoiceNotifier(),
);



class VoiceNotifier extends StateNotifier<bool>{

  VoiceNotifier()
      : super(true){

    load();

  }



  Future<void> load() async {

    final prefs =
        await SharedPreferences.getInstance();


    state =
        prefs.getBool("ai_voice") ?? true;

  }



  Future<void> toggle(bool value) async {


    state=value;


    final prefs =
        await SharedPreferences.getInstance();


    await prefs.setBool(
      "ai_voice",
      value,
    );

  }

}