import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/services/gemini_service.dart';
import '../../core/services/tts_service.dart';

import '../image/image_provider.dart';
import '../pdf/pdf_provider.dart';

import 'chat_model.dart';
import 'chat_provider.dart';
import 'conversation_provider.dart';
import 'generation_provider.dart';



class ChatController {


  final Ref ref;


  ChatController(this.ref);







  Future<void> sendMessage(String text) async {



    final File? image =
    ref.read(selectedImageProvider);



    final File? pdf =
    ref.read(selectedPdfProvider);




    final String pdfText =
    ref.read(extractedPdfTextProvider);






    if(
    text.trim().isEmpty &&
        image == null &&
        pdf == null
    ){

      return;

    }






    ref
        .read(stopGenerationProvider.notifier)
        .state=false;



    ref
        .read(isGeneratingProvider.notifier)
        .state=true;






    String prompt =
        text.trim();






    if(image != null &&
        prompt.isEmpty){


      prompt =
      "Describe this image.";


    }







    if(pdf != null){


      prompt = """

You are analyzing a PDF.

PDF CONTENT:

$pdfText


USER QUESTION:

${text.trim().isEmpty
          ? "Summarize this PDF."
          : text.trim()}

""";


    }








    String? conversationId =
    ref.read(currentConversationProvider);






    if(conversationId == null){



      final title =
      text.isEmpty
          ? "New Chat"
          :
      text.length > 30
          ? "${text.substring(0,30)}..."
          :
      text;




      ref
          .read(conversationProvider.notifier)
          .createConversation(
        title,
      );




      conversationId =
          ref.read(currentConversationProvider);



    }






    final id =
    conversationId!;






    final userMessage =
    ChatMessage(


      id:
      DateTime.now()
          .millisecondsSinceEpoch
          .toString(),



      text:
      text.isEmpty
          ? prompt
          : text,



      isUser:true,



      timestamp:
      DateTime.now(),


    );







    ref
        .read(chatProvider.notifier)
        .addMessage(userMessage);




    ref
        .read(conversationProvider.notifier)
        .addMessage(
      id,
      userMessage,
    );









    try {



      if(image != null){



        final response =
        await GeminiService.sendImageMessage(

          image:image,

          prompt:prompt,

        );






        final ai =
        ChatMessage(


          id:
          DateTime.now()
              .millisecondsSinceEpoch
              .toString(),



          text:
          response,



          isUser:false,



          parentMessage:
          prompt,



          timestamp:
          DateTime.now(),


        );







        ref
            .read(chatProvider.notifier)
            .addMessage(ai);




        ref
            .read(conversationProvider.notifier)
            .addMessage(
          id,
          ai,
        );



        await TtsService.speak(response);



        ref
            .read(selectedImageProvider.notifier)
            .state=null;



        return;


      }









      final typing =
      ChatMessage(


        id:
        DateTime.now()
            .millisecondsSinceEpoch
            .toString(),



        text:"",



        isUser:false,



        isTyping:true,



        parentMessage:
        prompt,



        timestamp:
        DateTime.now(),


      );







      ref
          .read(chatProvider.notifier)
          .addMessage(typing);







      String answer="";






      await for(
      final chunk
      in GeminiService.streamMessage(prompt)

      ){



        if(
        ref.read(stopGenerationProvider)
        ){

          break;

        }





        answer += chunk;




        ref
            .read(chatProvider.notifier)
            .updateLastMessage(

          typing.copyWith(

            text:
            answer,


            isTyping:false,

          ),

        );


      }








      final aiMessage =
      typing.copyWith(

        text:
        answer,


        isTyping:false,


      );







      ref
          .read(chatProvider.notifier)
          .updateLastMessage(aiMessage);





      ref
          .read(conversationProvider.notifier)
          .addMessage(
        id,
        aiMessage,
      );






      if(answer.trim().isNotEmpty){

        await TtsService.speak(answer);

      }






    }


    catch(e){


      ref
          .read(chatProvider.notifier)
          .addMessage(

        ChatMessage(

          id:
          DateTime.now()
              .millisecondsSinceEpoch
              .toString(),


          text:
          "⚠️ $e",


          isUser:false,


          timestamp:
          DateTime.now(),

        ),

      );


    }






    ref
        .read(isGeneratingProvider.notifier)
        .state=false;



  }









  Future<void> regenerate(
      String oldPrompt
      ) async {



    final conversationId =
    ref.read(currentConversationProvider);




    if(conversationId == null){

      return;

    }






    ref
        .read(isGeneratingProvider.notifier)
        .state=true;






    String answer="";






    final typing =
    ChatMessage(


      id:
      DateTime.now()
          .millisecondsSinceEpoch
          .toString(),



      text:"",



      isUser:false,



      isTyping:true,



      parentMessage:
      oldPrompt,



      timestamp:
      DateTime.now(),


    );







    ref
        .read(chatProvider.notifier)
        .addMessage(typing);







    await for(
    final chunk
    in GeminiService.streamMessage(oldPrompt)

    ){



      answer += chunk;




      ref
          .read(chatProvider.notifier)
          .updateLastMessage(

        typing.copyWith(

          text:
          answer,


          isTyping:false,

        ),

      );


    }






    final finalMessage =
    typing.copyWith(

      text:
      answer,


      isTyping:false,


    );







    ref
        .read(conversationProvider.notifier)
        .addMessage(
      conversationId,
      finalMessage,
    );






    await TtsService.speak(answer);






    ref
        .read(isGeneratingProvider.notifier)
        .state=false;



  }


}