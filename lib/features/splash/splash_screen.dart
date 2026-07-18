import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';



class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();

}




class _SplashScreenState
    extends State<SplashScreen>
    with SingleTickerProviderStateMixin {



  late AnimationController controller;

  late Animation<double> scale;

  late Animation<double> opacity;





  @override
  void initState(){

    super.initState();



    controller =
        AnimationController(

          vsync:this,

          duration:
          const Duration(seconds:2),

        );




    scale =
        Tween<double>(

          begin:0.5,

          end:1,

        ).animate(

          CurvedAnimation(

            parent:controller,

            curve:Curves.easeOut,

          ),

        );





    opacity =
        Tween<double>(

          begin:0,

          end:1,

        ).animate(

          CurvedAnimation(

            parent:controller,

            curve:Curves.easeIn,

          ),

        );





    controller.forward();





    Timer(

      const Duration(seconds:3),

      (){


        if(mounted){


          context.go('/');


        }


      },


    );


  }







  @override
  void dispose(){

    controller.dispose();

    super.dispose();

  }









  @override
  Widget build(BuildContext context){


    return Scaffold(


      backgroundColor:
      const Color(0xff0B1220),



      body:
      Center(


        child:
        AnimatedBuilder(


          animation:
          controller,



          builder:(context,child){



            return Opacity(


              opacity:
              opacity.value,



              child:
              Transform.scale(


                scale:
                scale.value,



                child:
                Column(


                  mainAxisSize:
                  MainAxisSize.min,



                  children:[



                    Container(


                      width:110,

                      height:110,



                      decoration:
                      BoxDecoration(


                        borderRadius:
                        BorderRadius.circular(32),



                        gradient:
                        const LinearGradient(


                          colors:[


                            Color(0xff8B5CF6),

                            Color(0xff6366F1),


                          ],


                        ),



                        boxShadow:[


                          BoxShadow(


                            color:
                            Colors.deepPurpleAccent,


                            blurRadius:40,


                            spreadRadius:5,


                          )


                        ],


                      ),





                      child:
                      const Icon(


                        Icons.auto_awesome,


                        size:60,


                        color:Colors.white,


                      ),


                    ),







                    const SizedBox(height:25),







                    const Text(


                      "WYRM AI",



                      style:
                      TextStyle(


                        color:
                        Colors.white,


                        fontSize:34,


                        fontWeight:
                        FontWeight.bold,


                        letterSpacing:2,


                      ),


                    ),







                    const SizedBox(height:8),







                    const Text(


                      "Your Personal AI Assistant",



                      style:
                      TextStyle(


                        color:
                        Colors.white54,


                        fontSize:14,


                      ),


                    ),







                    const SizedBox(height:35),







                    const SizedBox(


                      width:30,

                      height:30,



                      child:
                      CircularProgressIndicator(


                        strokeWidth:3,


                        color:
                        Colors.white,


                      ),


                    )



                  ],


                ),


              ),


            );


          },


        ),


      ),


    );


  }


}