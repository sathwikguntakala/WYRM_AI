import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'memory_model.dart';

import 'memory_service.dart';



final memoryProvider =

StateNotifierProvider<
MemoryNotifier,
List<MemoryItem>
>(

(ref)=>MemoryNotifier()

);





class MemoryNotifier
extends StateNotifier<List<MemoryItem>>{


MemoryNotifier()
:super([]){

load();

}





Future<void> load()
async {


state =
await MemoryService.getMemories();


}







Future<void> add(

String key,

String value,

)async{


await MemoryService.add(
key,
value
);


await load();


}






Future<void> delete(
String id
)async{


await MemoryService.delete(id);


await load();


}







Future<void> clear()
async{


await MemoryService.clear();


state=[];


}


}