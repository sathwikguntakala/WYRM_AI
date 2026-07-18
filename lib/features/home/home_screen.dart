import 'package:flutter/material.dart';

import '../chat/chat_screen.dart';



class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
      const Color(0xff0B1220),



      body:
      SafeArea(


        child:
        Padding(


          padding:
          const EdgeInsets.all(20),



          child:
          Column(


            crossAxisAlignment:
            CrossAxisAlignment.start,



            children:[



              Row(


                children:[



                  Container(


                    width:52,

                    height:52,



                    decoration:
                    BoxDecoration(


                      borderRadius:
                      BorderRadius.circular(16),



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


                      size:30,


                    ),


                  ),





                  const SizedBox(width:12),






                  const Column(


                    crossAxisAlignment:
                    CrossAxisAlignment.start,



                    children:[



                      Text(


                        "WYRM AI",



                        style:
                        TextStyle(


                          color:
                          Colors.white,


                          fontSize:24,


                          fontWeight:
                          FontWeight.bold,


                        ),


                      ),



                      Text(


                        "Your personal AI assistant",



                        style:
                        TextStyle(


                          color:
                          Colors.white54,


                        ),


                      ),


                    ],


                  )



                ],


              ),





              const SizedBox(height:40),






              const Text(


                "What can I help with?",



                style:
                TextStyle(


                  color:
                  Colors.white,


                  fontSize:22,


                  fontWeight:
                  FontWeight.bold,


                ),


              ),






              const SizedBox(height:20),






              Wrap(


                spacing:12,

                runSpacing:12,



                children:[



                  _card(
                    context,
                    "Explain",
                    Icons.school,
                  ),



                  _card(
                    context,
                    "Write",
                    Icons.edit,
                  ),



                  _card(
                    context,
                    "Image",
                    Icons.image,
                  ),



                  _card(
                    context,
                    "PDF",
                    Icons.picture_as_pdf,
                  ),



                ],


              ),






              const SizedBox(height:40),





              const Text(


                "Recent Chats",



                style:
                TextStyle(


                  color:
                  Colors.white,


                  fontSize:20,


                  fontWeight:
                  FontWeight.bold,


                ),


              ),





              const SizedBox(height:20),





              Expanded(


                child:
                Center(


                  child:
                  Column(


                    mainAxisSize:
                    MainAxisSize.min,



                    children:[


                      Icon(

                        Icons.chat_bubble_outline,

                        size:60,

                        color:
                        Colors.white24,

                      ),



                      SizedBox(height:10),



                      Text(

                        "No conversations yet",

                        style:
                        TextStyle(

                          color:
                          Colors.white54,

                        ),

                      ),



                    ],


                  ),


                ),


              )




            ],


          ),


        ),


      ),


    );


  }






  Widget _card(

      BuildContext context,

      String title,

      IconData icon,

      ){



    return InkWell(



      borderRadius:
      BorderRadius.circular(18),



      onTap:(){


        Navigator.push(


          context,


          MaterialPageRoute(


            builder:(_)=>
            const ChatScreen(),


          ),


        );


      },



      child:
      Container(


        width:150,


        padding:
        const EdgeInsets.all(18),



        decoration:
        BoxDecoration(


          color:
          const Color(0xff1B2435),



          borderRadius:
          BorderRadius.circular(18),


        ),



        child:
        Column(


          children:[



            Icon(


              icon,


              color:
              Colors.white,


              size:30,


            ),




            const SizedBox(height:10),





            Text(


              title,


              style:
              const TextStyle(


                color:
                Colors.white,


              ),


            )



          ],


        ),


      ),


    );


  }


}