import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../chat_provider.dart';
import '../chat_controller_provider.dart';
import 'chat_bubble.dart';



class MessageList extends ConsumerStatefulWidget {


  const MessageList({
    super.key,
  });



  @override
  ConsumerState<MessageList> createState()
      => _MessageListState();

}





class _MessageListState
    extends ConsumerState<MessageList> {



  final ScrollController _controller =
      ScrollController();





  @override
  void dispose(){

    _controller.dispose();

    super.dispose();

  }






  void _scrollDown(){


    Future.delayed(
      const Duration(milliseconds:100),
      (){


        if(_controller.hasClients){


          _controller.animateTo(

            _controller.position.maxScrollExtent,

            duration:
            const Duration(milliseconds:300),

            curve:
            Curves.easeOut,

          );


        }


      },
    );


  }







  @override
  Widget build(BuildContext context){



    final messages =
        ref.watch(chatProvider);





    ref.listen(
      chatProvider,
      (_,__){

        _scrollDown();

      },
    );






    return ListView.builder(


      controller:
      _controller,


      padding:
      const EdgeInsets.all(14),


      itemCount:
      messages.length,



      itemBuilder:
          (context,index){



        final message =
        messages[index];





        return ChatBubble(


          message:
          message,



          onRegenerate:

          message.isUser

              ? null

              :

              (){


            ref
                .read(chatControllerProvider)
                .regenerate(

              message.parentMessage ??
                  message.text,

            );


          },


        );


      },


    );


  }



}