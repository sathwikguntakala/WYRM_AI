import 'package:flutter/material.dart';

import 'memory_service.dart';



class MemoryScreen extends StatefulWidget {

  const MemoryScreen({super.key});


  @override
  State<MemoryScreen> createState()
      => _MemoryScreenState();

}




class _MemoryScreenState
    extends State<MemoryScreen> {


  List<Map<String,String>> memories = [];



  @override
  void initState(){

    super.initState();

    loadMemory();

  }





  Future<void> loadMemory() async {


    final data =
    await MemoryService.getAll();


    setState(() {

      memories = data;

    });


  }







  @override
  Widget build(BuildContext context){


    return Scaffold(



      backgroundColor:
      const Color(0xff0B1220),



      appBar:
      AppBar(


        title:
        const Text(
          "AI Memory",
        ),



        backgroundColor:
        const Color(0xff0B1220),



      ),




      body:


      memories.isEmpty


          ? const Center(


        child:
        Text(


          "No memories saved",



          style:
          TextStyle(

            color:
            Colors.white54,

          ),



        ),


      )



          :

      ListView.builder(



        itemCount:
        memories.length,



        itemBuilder:(context,index){



          final item =
          memories[index];



          return Card(



            color:
            const Color(0xff1B2435),



            margin:
            const EdgeInsets.all(10),




            child:
            ListTile(



              title:
              Text(


                item["key"] ?? "",



                style:
                const TextStyle(

                  color:
                  Colors.white,

                ),


              ),




              subtitle:
              Text(


                item["value"] ?? "",



                style:
                const TextStyle(

                  color:
                  Colors.white54,

                ),


              ),




              trailing:
              IconButton(



                icon:
                const Icon(

                  Icons.delete,

                  color:
                  Colors.red,

                ),



                onPressed:() async {



                  await MemoryService.deleteMemory(index);



                  loadMemory();



                },


              ),



            ),



          );



        },


      ),



    );


  }



}