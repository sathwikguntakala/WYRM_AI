import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'widgets/chat_app_bar.dart';
import 'widgets/chat_input.dart';
import 'widgets/conversation_drawer.dart';
import 'widgets/message_list.dart';



class ChatScreen extends ConsumerWidget {

  const ChatScreen({
    super.key,
  });



  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {



    return Scaffold(



      backgroundColor:
      const Color(0xff0B1220),





      drawer:
      const ConversationDrawer(),





      appBar:
      const ChatAppBar(),





      body:
      SafeArea(



        child:
        Column(



          children: [





            Expanded(



              child:
              MessageList(),



            ),







            Container(



              height:1,



              color:
              Colors.white10,



            ),







            const ChatInput(),





          ],



        ),



      ),



    );



  }



}