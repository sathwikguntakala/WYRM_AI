import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'personality_service.dart';



final personalityProvider =
StateNotifierProvider<PersonalityNotifier,String>((ref){


  return PersonalityNotifier();


});





class PersonalityNotifier
    extends StateNotifier<String>{


  PersonalityNotifier()
      : super("");



  Future<void> load() async {


    state =
    await PersonalityService.getPersonality();


  }






  Future<void> update(
      String value
      ) async {


    state=value;


    await PersonalityService.savePersonality(
      value,
    );


  }




}