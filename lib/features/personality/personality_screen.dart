import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import 'personality_provider.dart';



class PersonalityScreen
    extends ConsumerStatefulWidget{


  const PersonalityScreen({
    super.key,
  });



  @override
  ConsumerState<PersonalityScreen> createState()
  => _PersonalityScreenState();


}




class _PersonalityScreenState
    extends ConsumerState<PersonalityScreen>{


  final controller =
  TextEditingController();



  @override
  void initState(){

    super.initState();


    Future.microtask((){


      ref
          .read(personalityProvider.notifier)
          .load();


    });


  }





  @override
  Widget build(BuildContext context){


    final personality =
    ref.watch(personalityProvider);



    if(controller.text.isEmpty){

      controller.text=personality;

    }





    return Scaffold(


      backgroundColor:
      const Color(0xff0B1220),



      appBar:
      AppBar(

        title:
        const Text(
          "AI Personality",
        ),

        backgroundColor:
        const Color(0xff0B1220),

      ),





      body:
      Padding(

        padding:
        const EdgeInsets.all(16),



        child:
        Column(

          children:[


            const Text(

              "Tell WYRM AI how to behave",

              style:
              TextStyle(
                color:Colors.white,
                fontSize:18,
              ),

            ),



            const SizedBox(
              height:20,
            ),




            TextField(

              controller:
              controller,


              maxLines:
              8,


              style:
              const TextStyle(
                color:Colors.white,
              ),


              decoration:
              InputDecoration(

                hintText:
                "Example:\nBe concise.\nExplain like a teacher.",


                hintStyle:
                const TextStyle(
                  color:Colors.white54,
                ),


                filled:true,


                fillColor:
                const Color(0xff1B2435),


                border:
                OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(16),

                ),

              ),

            ),






            const SizedBox(
              height:20,
            ),





            SizedBox(

              width:
              double.infinity,


              child:
              ElevatedButton(

                onPressed:() async{


                  await ref
                      .read(
                    personalityProvider.notifier,
                  )
                      .update(
                    controller.text,
                  );



                  if(context.mounted){

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      const SnackBar(
                        content:
                        Text(
                          "Personality saved",
                        ),
                      ),

                    );

                  }


                },


                child:
                const Text(
                    "Save"
                ),

              ),

            )



          ],

        ),

      ),

    );


  }


}