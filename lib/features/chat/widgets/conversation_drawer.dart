import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../conversation_provider.dart';



class ConversationDrawer extends ConsumerStatefulWidget {

  const ConversationDrawer({
    super.key,
  });


  @override
  ConsumerState<ConversationDrawer> createState()
      => _ConversationDrawerState();

}







class _ConversationDrawerState
    extends ConsumerState<ConversationDrawer> {


  final TextEditingController search =
      TextEditingController();



  String query = "";





  @override
  void dispose(){

    search.dispose();

    super.dispose();

  }






  @override
  Widget build(BuildContext context) {


    final filtered =
        ref
            .read(conversationProvider.notifier)
            .search(query);





    return Drawer(


      backgroundColor:
      const Color(0xff0B1220),





      child:SafeArea(


        child:Column(


          children:[






            Padding(


              padding:
              const EdgeInsets.all(16),



              child:
              ElevatedButton.icon(



                style:
                ElevatedButton.styleFrom(


                  backgroundColor:
                  Colors.deepPurple,



                  minimumSize:
                  const Size(
                      double.infinity,
                      50
                  ),


                ),




                icon:
                const Icon(
                  Icons.add,
                ),




                label:
                const Text(
                  "New Chat",
                ),





                onPressed:(){



                  ref
                      .read(conversationProvider.notifier)
                      .createConversation(
                    "New Chat",
                  );



                  Navigator.pop(context);



                },


              ),


            ),








            Padding(


              padding:
              const EdgeInsets.symmetric(
                horizontal:16,
              ),




              child:
              TextField(



                controller:
                search,



                onChanged:(value){


                  setState((){

                    query=value;

                  });


                },



                style:
                const TextStyle(
                  color:Colors.white,
                ),




                decoration:
                InputDecoration(



                  hintText:
                  "Search chats",



                  hintStyle:
                  const TextStyle(
                    color:
                    Colors.white54,
                  ),




                  prefixIcon:
                  const Icon(
                    Icons.search,
                    color:
                    Colors.white54,
                  ),




                  filled:true,



                  fillColor:
                  const Color(
                      0xff1E293B
                  ),




                  border:
                  OutlineInputBorder(


                    borderRadius:
                    BorderRadius.circular(
                        14
                    ),


                    borderSide:
                    BorderSide.none,


                  ),



                ),


              ),


            ),






            const SizedBox(
              height:10,
            ),







            Expanded(



              child:
              ListView.builder(




                itemCount:
                filtered.length,




                itemBuilder:
                    (context,index){



                  final chat =
                  filtered[index];






                  return ListTile(




                    leading:
                    Icon(


                      chat.isPinned
                          ? Icons.push_pin
                          : Icons.chat,


                      color:
                      Colors.white70,


                    ),






                    title:
                    Text(



                      chat.title,



                      maxLines:1,



                      overflow:
                      TextOverflow.ellipsis,




                      style:
                      const TextStyle(


                        color:
                        Colors.white,


                      ),


                    ),








                    onTap:(){





                      ref
                          .read(
                          conversationProvider.notifier
                      )
                          .selectConversation(
                        chat.id,
                      );




                      Navigator.pop(context);



                    },







                    onLongPress:(){





                      showModalBottomSheet(



                        context:context,



                        backgroundColor:
                        const Color(
                            0xff1E293B
                        ),





                        builder:(context){



                          return Wrap(



                            children:[






                              ListTile(



                                leading:
                                const Icon(

                                  Icons.push_pin,

                                  color:
                                  Colors.white,

                                ),





                                title:
                                Text(


                                  chat.isPinned
                                      ? "Unpin"
                                      : "Pin",



                                  style:
                                  const TextStyle(


                                    color:
                                    Colors.white,


                                  ),


                                ),






                                onTap:(){



                                  ref
                                      .read(
                                      conversationProvider.notifier
                                  )
                                      .pinConversation(
                                    chat.id,
                                  );



                                  Navigator.pop(context);



                                },



                              ),







                              ListTile(



                                leading:
                                const Icon(


                                  Icons.delete,


                                  color:
                                  Colors.red,


                                ),





                                title:
                                const Text(


                                  "Delete",


                                  style:
                                  TextStyle(


                                    color:
                                    Colors.white,


                                  ),


                                ),






                                onTap:(){



                                  ref
                                      .read(
                                      conversationProvider.notifier
                                  )
                                      .deleteConversation(
                                    chat.id,
                                  );



                                  Navigator.pop(context);



                                },



                              ),






                            ],



                          );



                        },



                      );




                    },



                  );



                },


              ),



            ),





          ],


        ),


      ),


    );


  }



}