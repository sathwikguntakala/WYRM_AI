import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/tts_service.dart';

import '../../settings/settings_screen.dart';
import '../chat_export_service.dart';
import '../chat_provider.dart';
import '../conversation_provider.dart';


class ChatAppBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {

  const ChatAppBar({
    super.key,
  });


  @override
  Size get preferredSize =>
      const Size.fromHeight(72);


  @override
  ConsumerState<ChatAppBar> createState() =>
      _ChatAppBarState();

}




class _ChatAppBarState
    extends ConsumerState<ChatAppBar> {


  bool muted = false;



  @override
  Widget build(BuildContext context) {


    final messages =
        ref.watch(chatProvider);



    return AppBar(


      backgroundColor:
          const Color(0xFF0B1220),


      elevation:0,



      title:Row(

        children:[


          Container(

            width:46,

            height:46,


            decoration:BoxDecoration(


              borderRadius:
              BorderRadius.circular(14),


              gradient:
              const LinearGradient(

                colors:[

                  Color(0xff8B5CF6),
                  Color(0xff6366F1),

                ],

              ),


            ),


            child:
            const Icon(

              Icons.auto_awesome,

              color:Colors.white,

            ),


          ),



          const SizedBox(width:12),





          const Column(


            crossAxisAlignment:
            CrossAxisAlignment.start,


            children:[


              Text(

                "WYRM AI",

                style:TextStyle(

                  fontWeight:
                  FontWeight.bold,

                  fontSize:18,

                ),

              ),




              Text(

                "Online",

                style:TextStyle(

                  color:
                  Colors.greenAccent,

                  fontSize:12,

                ),

              ),



            ],


          ),



        ],

      ),





      actions:[





        IconButton(


          tooltip:
          "AI Voice",


          icon:Icon(

            muted
                ? Icons.volume_off
                : Icons.volume_up,


            color:
            muted
                ? Colors.redAccent
                : Colors.white,

          ),




          onPressed:(){


            TtsService.toggleMute();


            setState(() {


              muted =
                  TtsService.muted;


            });


          },


        ),








        IconButton(


          icon:
          const Icon(
              Icons.add_comment_outlined
          ),




          onPressed:(){



            ref
                .read(chatProvider.notifier)
                .clearChat();




            ref
                .read(conversationProvider.notifier)
                .createConversation(
              "New Chat",
            );



          },


        ),









        PopupMenuButton<String>(



          color:
          const Color(0xff1B2435),





          onSelected:(value)async{



            switch(value){



              case "share":



                if(messages.isEmpty)
                  return;



                await ChatExportService
                    .shareChat(messages);



                break;







              case "export":



                if(messages.isEmpty)
                  return;




                final file =
                await ChatExportService
                    .exportTxt(messages);




                if(context.mounted){


                  ScaffoldMessenger
                      .of(context)
                      .showSnackBar(


                    SnackBar(

                      content:
                      Text(
                          "Saved ${file.path}"
                      ),

                    ),


                  );


                }



                break;







              case "clear":



                ref
                    .read(chatProvider.notifier)
                    .clearChat();



                break;







              case "settings":



                Navigator.push(


                  context,


                  MaterialPageRoute(


                    builder:(_)=>
                    const SettingsScreen(),


                  ),


                );



                break;








              case "about":



                showAboutDialog(


                  context:context,


                  applicationName:
                  "WYRM AI",


                  applicationVersion:
                  "1.0.0",


                  applicationLegalese:
                  "Created by Sathwik",


                );



                break;



            }



          },







          itemBuilder:(_)=>[



            const PopupMenuItem(


              value:"share",


              child:
              Text(
                  "Share Chat"
              ),


            ),






            const PopupMenuItem(


              value:"export",


              child:
              Text(
                  "Export TXT"
              ),


            ),






            const PopupMenuItem(


              value:"clear",


              child:
              Text(
                  "Clear Chat"
              ),


            ),






            const PopupMenuItem(


              value:"settings",


              child:
              Text(
                  "Settings"
              ),


            ),






            const PopupMenuItem(


              value:"about",


              child:
              Text(
                  "About"
              ),


            ),



          ],




        )



      ],


    );


  }


}