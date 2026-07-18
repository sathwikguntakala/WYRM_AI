import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../generation_provider.dart';


class SendButton extends ConsumerWidget {

  final bool sending;
  final VoidCallback onPressed;


  const SendButton({
    super.key,
    required this.sending,
    required this.onPressed,
  });



  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {


    final generating =
        ref.watch(isGeneratingProvider);



    if(generating){

      return IconButton(

        icon: const Icon(
          Icons.stop_circle,
          color: Colors.redAccent,
          size:32,
        ),


        onPressed: (){

          ref
              .read(stopGenerationProvider.notifier)
              .state = true;

        },

      );

    }




    return IconButton(

      icon: const Icon(

        Icons.send_rounded,

        color: Colors.deepPurpleAccent,

        size:30,

      ),


      onPressed:
          sending
              ? null
              : onPressed,


    );

  }

}