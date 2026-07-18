import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import '../chat_model.dart';



class MessageBubble extends StatelessWidget {


  final ChatMessage message;


  final VoidCallback? onRegenerate;



  const MessageBubble({

    super.key,

    required this.message,

    this.onRegenerate,

  });






  @override
  Widget build(BuildContext context) {



    final isUser =
        message.isUser;





    return Align(


      alignment:

      isUser

          ? Alignment.centerRight

          : Alignment.centerLeft,





      child:

      Container(


        margin:

        const EdgeInsets.symmetric(

          horizontal:12,

          vertical:6,

        ),




        padding:

        const EdgeInsets.all(14),




        constraints:

        const BoxConstraints(

          maxWidth:350,

        ),





        decoration:

        BoxDecoration(


          color:

          isUser

              ? const Color(0xff6366F1)

              : const Color(0xff1B2435),




          borderRadius:

          BorderRadius.circular(18),



        ),




        child:

        Column(


          crossAxisAlignment:

          CrossAxisAlignment.start,



          children:[




            if(!isUser)


              MarkdownBody(


                data:

                message.text,



                selectable:

                true,



              )




            else


              Text(


                message.text,



                style:

                const TextStyle(

                  color:Colors.white,

                  fontSize:16,

                ),



              ),





            if(!isUser)

              Row(


                mainAxisSize:

                MainAxisSize.min,



                children:[





                  IconButton(


                    icon:

                    const Icon(

                      Icons.copy,

                      size:18,

                      color:Colors.white70,

                    ),



                    onPressed:(){



                      Clipboard.setData(

                        ClipboardData(

                          text:

                          message.text,

                        ),

                      );




                      ScaffoldMessenger.of(context)

                          .showSnackBar(

                        const SnackBar(

                          content:

                          Text(

                            "Copied"

                          ),

                        ),

                      );



                    },

                  ),





                  IconButton(


                    icon:

                    const Icon(

                      Icons.refresh,

                      size:18,

                      color:Colors.white70,

                    ),




                    onPressed:

                    onRegenerate,



                  ),




                ],



              )




          ],



        ),



      ),


    );


  }


}