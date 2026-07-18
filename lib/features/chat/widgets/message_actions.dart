import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class MessageActions extends StatelessWidget {

  final String text;


  const MessageActions({
    super.key,
    required this.text,
  });



  @override
  Widget build(BuildContext context) {


    return Row(

      mainAxisSize: MainAxisSize.min,


      children: [


        IconButton(

          icon: const Icon(
            Icons.copy,
            size:18,
            color:Colors.white70,
          ),


          onPressed:() async {

            await Clipboard.setData(
              ClipboardData(
                text:text,
              ),
            );


            ScaffoldMessenger.of(context)
                .showSnackBar(

              const SnackBar(
                content:
                    Text("Copied"),
                duration:
                    Duration(seconds:1),
              ),

            );


          },

        ),



      ],

    );

  }

}