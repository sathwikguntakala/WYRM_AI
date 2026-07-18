import 'dart:io';

import 'package:google_generative_ai/google_generative_ai.dart';

import '../../features/memory/memory_service.dart';
import '../../features/personality/personality_service.dart';

import '../constants/api_constants.dart';
import 'web_search_service.dart';



class GeminiService {


  GeminiService._();



  static final GenerativeModel _model =
      GenerativeModel(

        model: 'gemini-3.1-flash-lite',

        apiKey: ApiConstants.geminiApiKey,

      );





  static const String _systemPrompt = """

You are WYRM AI.

You are a personal AI assistant.

Rules:

- Your name is WYRM AI.
- Never say you are Gemini.
- Answer naturally.
- Use memory when provided.
- Follow personality settings.
- Keep answers useful.
- Use Markdown when helpful.

""";









  static Future<String> sendMessage(
      String prompt
      ) async {


    try {


      final memory =
          await MemoryService.getContext();



      final personality =
          await PersonalityService.getPersonality();





      await _detectMemory(prompt);





      String webContext = "";



      final lower =
          prompt.toLowerCase();




      final needsWeb = [

        "today",
        "latest",
        "news",
        "weather",
        "price",
        "current",
        "live",
        "score",

      ].any(lower.contains);





      if(needsWeb){


        final result =
            await WebSearchService.search(prompt);



        if(result != null &&
            result.isNotEmpty){


          webContext = """

LIVE INFORMATION:

$result

""";

        }

      }








      final response =

      await _model.generateContent([



        Content.text(

          """

$_systemPrompt



AI PERSONALITY:

$personality




USER MEMORY:

$memory




$webContext



User:

$prompt


"""

        )

      ]);





      return response.text ??

          "Sorry, I could not answer.";



    }

    catch(e){


      return "Error: $e";


    }


  }













  static Stream<String> streamMessage(
      String prompt
      ) async* {



    try {



      final memory =
          await MemoryService.getContext();



      final personality =
          await PersonalityService.getPersonality();





      await _detectMemory(prompt);






      final stream =

      _model.generateContentStream([




        Content.text(



          """

$_systemPrompt




AI PERSONALITY:

$personality




USER MEMORY:

$memory




User:

$prompt



"""

        )

      ]);






      await for(
      final chunk in stream
      ){


        if(chunk.text != null &&
            chunk.text!.isNotEmpty){


          yield chunk.text!;


        }


      }



    }

    catch(e){


      yield "Error: $e";


    }


  }













  static Future<void> _detectMemory(
      String prompt
      ) async {



    final lower =
        prompt.toLowerCase();




    if(!lower.startsWith(
        "remember my"
    )){


      return;


    }






    final data =

    prompt.substring(
      "remember my".length,
    );






    final split =
        data.split("is");






    if(split.length == 2){



      await MemoryService.addMemory(

        split[0].trim(),

        split[1].trim(),

      );


    }



  }













  static Future<String> sendImageMessage({


    required File image,


    required String prompt,


  }) async {



    try {



      final bytes =
          await image.readAsBytes();





      final memory =
          await MemoryService.getContext();





      final personality =
          await PersonalityService.getPersonality();







      final response =

      await _model.generateContent([




        Content.multi([





          TextPart(

"""

$_systemPrompt



AI PERSONALITY:

$personality



USER MEMORY:

$memory



User:

$prompt


"""

          ),






          DataPart(

            "image/jpeg",

            bytes,

          )




        ])




      ]);







      return response.text ??

          "Unable to analyze image.";






    }

    catch(e){


      return "Error: $e";


    }


  }



}