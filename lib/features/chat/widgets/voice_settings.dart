import 'package:flutter/material.dart';
import '../../../core/services/tts_service.dart';



class VoiceSettings extends StatefulWidget {


  const VoiceSettings({
    super.key,
  });



  @override
  State<VoiceSettings> createState()
      => _VoiceSettingsState();


}




class _VoiceSettingsState
    extends State<VoiceSettings>{



  double speed =
      0.45;



  bool enabled =
      true;



  @override
  Widget build(BuildContext context){


    return Column(

      children:[


        SwitchListTile(

          title:
              const Text(
                "AI Voice",
                style:
                    TextStyle(
                      color:Colors.white,
                    ),
              ),


          value:
              enabled,


          onChanged:(v){


            setState(() {

              enabled=v;

            });


            TtsService.enabled=v;


          },


        ),




        Slider(

          value:
              speed,


          min:
              0.2,


          max:
              1.0,


          divisions:
              8,


          label:
              "Speed",


          onChanged:(v){


            setState(() {

              speed=v;

            });


            TtsService.setSpeed(v);


          },

        ),



        ElevatedButton.icon(

          icon:
              const Icon(
                Icons.stop,
              ),


          label:
              const Text(
                "Stop Speaking",
              ),


          onPressed:
              TtsService.stop,


        )

      ],


    );


  }


}