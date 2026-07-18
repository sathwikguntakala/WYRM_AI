import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';



class MemoryService {


  static const String _key =
      "wyrm_memories";






  static Future<List<Map<String, dynamic>>> getMemories() async {


    final prefs =
        await SharedPreferences.getInstance();



    final data =
        prefs.getStringList(_key) ?? [];




    return data.map((e){


      return Map<String,dynamic>.from(

        jsonDecode(e),

      );


    }).toList();


  }







  // USED BY MEMORY SCREEN

  static Future<List<Map<String,String>>> getAll() async {


    final memories =
        await getMemories();



    return memories.map((e){


      return {


        "key":
        e["key"].toString(),



        "value":
        e["value"].toString(),


      };


    }).toList();


  }








  static Future<String> getContext() async {



    final memories =
        await getMemories();




    if(memories.isEmpty){

      return "";

    }





    String context =
        "USER MEMORY:\n";





    for(final memory in memories){



      context +=

      "${memory['key']}: ${memory['value']}\n";



    }





    return context;



  }









  static Future<void> addMemory(

      String key,

      String value,

      ) async {




    final prefs =
        await SharedPreferences.getInstance();




    final memories =
        await getMemories();





    memories.add({


      "key":

      key,



      "value":

      value,



      "time":

      DateTime.now()

          .toIso8601String(),


    });







    await prefs.setStringList(


      _key,



      memories

          .map(

              (e)=>jsonEncode(e)

      )

          .toList(),



    );



  }









  static Future<void> deleteMemory(

      int index,

      ) async {




    final prefs =
        await SharedPreferences.getInstance();




    final memories =
        await getMemories();





    if(index >=0 &&

        index < memories.length){



      memories.removeAt(index);



    }







    await prefs.setStringList(


      _key,



      memories

          .map(

              (e)=>jsonEncode(e)

      )

          .toList(),



    );



  }









  static Future<void> clearAll() async {



    final prefs =
        await SharedPreferences.getInstance();




    await prefs.remove(_key);



  }




}