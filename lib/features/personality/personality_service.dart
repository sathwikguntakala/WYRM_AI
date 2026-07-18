import 'package:shared_preferences/shared_preferences.dart';


class PersonalityService {


  static const String _key =
      "wyrm_personality";



  static Future<void> savePersonality(
      String text
      ) async {


    final prefs =
        await SharedPreferences.getInstance();


    await prefs.setString(
      _key,
      text,
    );


  }






  static Future<String> getPersonality() async {


    final prefs =
        await SharedPreferences.getInstance();


    return prefs.getString(_key) ?? "";

  }







  static Future<void> clear() async {


    final prefs =
        await SharedPreferences.getInstance();


    await prefs.remove(_key);


  }


}