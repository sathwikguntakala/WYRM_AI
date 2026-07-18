import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../image/image_provider.dart';
import '../../image/image_service.dart';

import '../../pdf/pdf_provider.dart';
import '../../pdf/pdf_service.dart';

import '../chat_controller_provider.dart';

import 'attachment_button.dart';
import 'image_preview.dart';
import 'message_input_field.dart';
import 'send_button.dart';
import 'voice_button.dart';



class ChatInput extends ConsumerStatefulWidget {

  const ChatInput({
    super.key,
  });


  @override
  ConsumerState<ChatInput> createState()
      => _ChatInputState();

}




class _ChatInputState
    extends ConsumerState<ChatInput> {


  final TextEditingController controller =
      TextEditingController();


  final FocusNode focusNode =
      FocusNode();



  bool sending = false;



  @override
  void dispose(){

    controller.dispose();

    focusNode.dispose();

    super.dispose();

  }





  Future<void> send() async {


    if(sending) return;



    final image =
        ref.read(selectedImageProvider);


    final pdf =
        ref.read(selectedPdfProvider);



    if(
    controller.text.trim().isEmpty &&
        image == null &&
        pdf == null
    ){

      return;

    }



    setState(() {

      sending=true;

    });



    final text =
        controller.text;



    controller.clear();




    try{


      await ref
          .read(chatControllerProvider)
          .sendMessage(text);



    }
    finally{


      if(mounted){

        setState(() {

          sending=false;

        });

      }

    }


  }







  Future<void> pickGallery() async {


    final image =
        await ImageService.pickFromGallery();



    if(image != null){

      ref
          .read(selectedImageProvider.notifier)
          .state=image;

    }

  }






  Future<void> pickCamera() async {


    final image =
        await ImageService.pickFromCamera();



    if(image != null){

      ref
          .read(selectedImageProvider.notifier)
          .state=image;

    }

  }







  Future<void> pickPdf() async {


    final pdf =
        await PdfService.pickPdf();



    if(pdf==null) return;



    ref
        .read(selectedPdfProvider.notifier)
        .state=pdf;




    final text =
        await PdfService.extractText(pdf);




    ref
        .read(extractedPdfTextProvider.notifier)
        .state=text;


  }








  void showPicker(){


    showModalBottomSheet(

      context:context,

      backgroundColor:
      const Color(0xff1B2435),


      builder:(context){


        return SafeArea(

          child:Wrap(

            children:[


              ListTile(

                leading:
                const Icon(
                  Icons.photo,
                  color:Colors.white,
                ),


                title:
                const Text(
                  "Gallery",
                  style:
                  TextStyle(
                    color:Colors.white,
                  ),
                ),


                onTap:(){

                  Navigator.pop(context);

                  pickGallery();

                },

              ),





              ListTile(

                leading:
                const Icon(
                  Icons.camera_alt,
                  color:Colors.white,
                ),


                title:
                const Text(
                  "Camera",
                  style:
                  TextStyle(
                    color:Colors.white,
                  ),
                ),


                onTap:(){

                  Navigator.pop(context);

                  pickCamera();

                },

              ),





              ListTile(

                leading:
                const Icon(
                  Icons.picture_as_pdf,
                  color:Colors.red,
                ),


                title:
                const Text(
                  "PDF",
                  style:
                  TextStyle(
                    color:Colors.white,
                  ),
                ),


                onTap:(){

                  Navigator.pop(context);

                  pickPdf();

                },

              ),


            ],

          ),

        );


      },

    );


  }








  @override
  Widget build(BuildContext context){



    final File? image =
        ref.watch(selectedImageProvider);



    final File? pdf =
        ref.watch(selectedPdfProvider);





    return SafeArea(

      top:false,


      child:Column(

        mainAxisSize:
        MainAxisSize.min,


        children:[



          if(image!=null)

            ImagePreview(

              image:image,


              onRemove:(){

                ref
                    .read(selectedImageProvider.notifier)
                    .state=null;

              },

            ),







          if(pdf!=null)

            Container(

              margin:
              const EdgeInsets.all(12),


              padding:
              const EdgeInsets.all(12),


              decoration:
              BoxDecoration(

                color:
                const Color(0xff1B2435),


                borderRadius:
                BorderRadius.circular(12),

              ),



              child:Row(

                children:[


                  const Icon(
                    Icons.picture_as_pdf,
                    color:Colors.red,
                  ),


                  const SizedBox(
                    width:10,
                  ),



                  Expanded(

                    child:Text(

                      pdf.path
                          .split(
                          Platform.pathSeparator
                      )
                          .last,


                      style:
                      const TextStyle(
                        color:Colors.white,
                      ),


                      overflow:
                      TextOverflow.ellipsis,

                    ),

                  ),




                  IconButton(

                    icon:
                    const Icon(
                      Icons.close,
                      color:Colors.white,
                    ),


                    onPressed:(){

                      ref
                          .read(selectedPdfProvider.notifier)
                          .state=null;



                      ref
                          .read(extractedPdfTextProvider.notifier)
                          .state="";


                    },

                  ),


                ],

              ),

            ),







          Container(

            padding:
            const EdgeInsets.fromLTRB(
              14,
              10,
              14,
              14,
            ),



            decoration:
            const BoxDecoration(

              color:
              Color(0xff0B1220),


              border:
              Border(
                top:
                BorderSide(
                  color:Colors.white10,
                ),
              ),

            ),





            child:Row(

              crossAxisAlignment:
              CrossAxisAlignment.end,


              children:[



                AttachmentButton(
                  onPressed:showPicker,
                ),





                Expanded(

                  child:
                  MessageInputField(

                    controller:
                    controller,


                    focusNode:
                    focusNode,


                    onSubmitted:
                    send,

                  ),

                ),





                const SizedBox(
                  width:8,
                ),





                VoiceButton(
                  controller:
                  controller,
                ),






                const SizedBox(
                  width:8,
                ),





                SendButton(

                  sending:
                  sending,


                  onPressed:
                  send,

                ),


              ],

            ),

          ),



        ],

      ),

    );


  }


}