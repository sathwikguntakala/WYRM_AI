import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;


class VoiceButton extends StatefulWidget {


  final TextEditingController controller;


  const VoiceButton({

    super.key,

    required this.controller,

  });



  @override
  State<VoiceButton> createState()
      => _VoiceButtonState();

}





class _VoiceButtonState
    extends State<VoiceButton> {


  final stt.SpeechToText speech =
      stt.SpeechToText();



  bool listening = false;




  Future<void> toggleVoice() async {


    if(listening){


      await speech.stop();


      setState(() {

        listening = false;

      });


      return;

    }






    final available =
        await speech.initialize(

          onStatus:(status){

            if(status == "done"){

              if(mounted){

                setState(() {

                  listening=false;

                });

              }

            }

          },

          onError:(error){

            if(mounted){

              setState(() {

                listening=false;

              });

            }

          },

        );





    if(!available){

      return;

    }






    setState(() {

      listening=true;

    });






    await speech.listen(


      onResult:(result){


        widget.controller.text =
            result.recognizedWords;



        widget.controller.selection =
            TextSelection.fromPosition(

              TextPosition(

                offset:
                    widget.controller.text.length,

              ),

            );


      },


    );



  }








  @override
  Widget build(BuildContext context){


    return IconButton(


      icon:

      Icon(


        listening

            ? Icons.mic

            : Icons.mic_none,


        color:

        listening

            ? Colors.redAccent

            : Colors.white70,


        size:28,


      ),



      onPressed:
          toggleVoice,


    );


  }


}