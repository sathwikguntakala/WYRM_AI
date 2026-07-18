import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:intl/intl.dart';
import 'package:markdown/markdown.dart' as markdown;

import '../chat_model.dart';
import 'code_block.dart';



class ChatBubble extends StatelessWidget {


  final ChatMessage message;

  final VoidCallback? onRegenerate;



  const ChatBubble({

    super.key,

    required this.message,

    this.onRegenerate,

  });





  @override
  Widget build(BuildContext context) {


    final bool isUser =
        message.isUser;



    return Align(


      alignment:

      isUser

          ? Alignment.centerRight

          : Alignment.centerLeft,



      child: Container(


        margin:
        const EdgeInsets.only(
          bottom:14,
        ),



        padding:
        const EdgeInsets.all(14),



        constraints:
        const BoxConstraints(
          maxWidth:380,
        ),



        decoration:
        BoxDecoration(

          color:

          isUser

              ? Colors.deepPurple

              : const Color(0xff1E293B),


          borderRadius:
          BorderRadius.circular(20),


        ),



        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children:[



            message.isTyping

                ? const TypingIndicator()


                :

            isUser

                ? Text(

              message.text,

              style:
              const TextStyle(

                color:Colors.white,

                fontSize:15,

              ),

            )


                :

            MarkdownBody(


              data:
              message.text,


              selectable:true,


              builders:{


                "code":

                CodeBlockBuilder(),

              },


              styleSheet:

              MarkdownStyleSheet(


                p:

                const TextStyle(

                  color:Colors.white,

                  fontSize:15,

                  height:1.5,

                ),


                code:

                const TextStyle(

                  color:Colors.greenAccent,

                  fontFamily:"monospace",

                ),


              ),

            ),




            const SizedBox(
              height:10,
            ),




            Row(

              mainAxisSize:
              MainAxisSize.min,


              children:[



                Text(

                  DateFormat(
                    "hh:mm a",
                  )
                      .format(
                    message.timestamp,
                  ),


                  style:
                  const TextStyle(

                    color:
                    Colors.white38,

                    fontSize:11,

                  ),

                ),





                if(!isUser)...[



                  const SizedBox(
                    width:10,
                  ),




                  _button(

                    Icons.copy,

                    () async {


                      await Clipboard.setData(

                        ClipboardData(

                          text:
                          message.text,

                        ),

                      );



                      if(context.mounted){

                        ScaffoldMessenger.of(context)
                            .showSnackBar(

                          const SnackBar(

                            content:
                            Text(
                              "Copied",
                            ),

                            duration:
                            Duration(
                              milliseconds:700,
                            ),

                          ),

                        );

                      }


                    },

                  ),





                  _button(

                    Icons.refresh,

                    onRegenerate ?? (){},

                  ),




                  _button(

                    Icons.thumb_up_alt_outlined,

                    (){},

                  ),




                  _button(

                    Icons.thumb_down_alt_outlined,

                    (){},

                  ),



                ]

              ],

            )



          ],


        ),


      ),


    );

  }






  Widget _button(
      IconData icon,
      VoidCallback action,
      ){

    return IconButton(

      padding:
      EdgeInsets.zero,


      constraints:
      const BoxConstraints(),


      icon:

      Icon(

        icon,

        size:18,

        color:
        Colors.white54,

      ),


      onPressed:
      action,

    );

  }


}








class CodeBlockBuilder
    extends MarkdownElementBuilder {



  @override
  Widget visitElementAfter(

      markdown.Element element,

      TextStyle? preferredStyle,

      ){


    return CodeBlock(

      code:
      element.textContent,


      language:

      element.attributes["class"]

          ?.replaceFirst(

        "language-",

        "",

      )

          ??
          "code",

    );


  }


}










class TypingIndicator extends StatefulWidget {


  const TypingIndicator({

    super.key,

  });



  @override
  State<TypingIndicator> createState()
  =>
      _TypingIndicatorState();



}






class _TypingIndicatorState

    extends State<TypingIndicator>

    with SingleTickerProviderStateMixin {


  late AnimationController controller;




  @override
  void initState(){


    super.initState();



    controller =
        AnimationController(

          vsync:this,


          duration:
          const Duration(
            milliseconds:900,
          ),

        )

          ..repeat();


  }







  @override
  void dispose(){

    controller.dispose();

    super.dispose();

  }







  @override
  Widget build(BuildContext context){


    return AnimatedBuilder(

      animation:
      controller,


      builder:
          (context,child){


        final dots =

        "." *

            ((controller.value * 3)

                .floor()+1);




        return Text(

          "WYRM AI thinking$dots",


          style:

          const TextStyle(

            color:
            Colors.white70,


            fontStyle:
            FontStyle.italic,


          ),


        );


      },


    );


  }


}