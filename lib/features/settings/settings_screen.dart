import 'package:flutter/material.dart';

import '../memory/memory_screen.dart';


class SettingsScreen extends StatelessWidget {

  const SettingsScreen({
    super.key,
  });



  @override
  Widget build(BuildContext context) {


    return Scaffold(


      backgroundColor:
          const Color(0xff0B1220),



      appBar: AppBar(


        title:
            const Text(
              "Settings",
            ),


        backgroundColor:
            const Color(0xff0B1220),


        elevation:
            0,


      ),






      body:


      ListView(


        children:[





          const ListTile(


            leading:
            Icon(
              Icons.dark_mode,
              color:Colors.white,
            ),



            title:
            Text(

              "Dark Theme",

              style:
              TextStyle(
                color:Colors.white,
              ),

            ),



            trailing:
            Icon(

              Icons.chevron_right,

              color:
              Colors.white54,

            ),



          ),





          const Divider(
            color:Colors.white12,
          ),








          const ListTile(


            leading:
            Icon(

              Icons.smart_toy,

              color:
              Colors.white,

            ),




            title:
            Text(

              "AI Model",

              style:
              TextStyle(
                color:Colors.white,
              ),

            ),




            subtitle:
            Text(

              "Gemini Flash",

              style:
              TextStyle(
                color:Colors.white54,
              ),

            ),



          ),





          const Divider(
            color:Colors.white12,
          ),







          ListTile(


            leading:
            const Icon(

              Icons.psychology,

              color:
              Colors.purpleAccent,

            ),




            title:
            const Text(

              "WYRM Memory",

              style:
              TextStyle(
                color:Colors.white,
              ),

            ),




            subtitle:
            const Text(

              "Manage saved AI memories",

              style:
              TextStyle(
                color:Colors.white54,
              ),

            ),





            trailing:
            const Icon(

              Icons.chevron_right,

              color:
              Colors.white54,

            ),




            onTap:(){


              Navigator.push(

                context,

                MaterialPageRoute(

                  builder:
                  (_) =>
                  const MemoryScreen(),

                ),

              );


            },



          ),






          const Divider(
            color:Colors.white12,
          ),






          const ListTile(


            leading:
            Icon(

              Icons.record_voice_over,

              color:
              Colors.white,

            ),




            title:
            Text(

              "Voice Settings",

              style:
              TextStyle(
                color:Colors.white,
              ),

            ),



            subtitle:
            Text(

              "AI voice and speech",

              style:
              TextStyle(
                color:Colors.white54,
              ),

            ),



          ),





          const Divider(
            color:Colors.white12,
          ),






          const ListTile(


            leading:
            Icon(

              Icons.delete_forever,

              color:
              Colors.red,

            ),




            title:
            Text(

              "Clear All Conversations",

              style:
              TextStyle(

                color:
                Colors.red,

              ),

            ),



          ),





          const Divider(
            color:Colors.white12,
          ),







          const ListTile(


            leading:
            Icon(

              Icons.info_outline,

              color:
              Colors.white,

            ),




            title:
            Text(

              "About WYRM AI",

              style:
              TextStyle(
                color:Colors.white,
              ),

            ),




            subtitle:
            Text(

              "Version 1.0.0",

              style:
              TextStyle(
                color:Colors.white54,
              ),

            ),



          ),




        ],


      ),


    );


  }


}