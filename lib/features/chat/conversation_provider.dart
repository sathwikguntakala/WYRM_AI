import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/storage_service.dart';
import 'chat_model.dart';
import 'chat_provider.dart';
import 'conversation_model.dart';


const String _storageKey = "wyrm_conversations";


final currentConversationProvider =
    StateProvider<String?>((ref) => null);



final conversationProvider =
    StateNotifierProvider<ConversationNotifier, List<Conversation>>(
      (ref) => ConversationNotifier(ref),
    );



class ConversationNotifier extends StateNotifier<List<Conversation>> {


  final Ref ref;



  ConversationNotifier(this.ref) : super([]){


    Future.microtask(() async {

      await initialize();

    });


  }







  Future<void> initialize() async {


    await loadConversations();



    if(state.isEmpty){


      final conversation =
      Conversation(

        id:
        DateTime.now()
            .millisecondsSinceEpoch
            .toString(),


        title:
        "New Chat",


        createdAt:
        DateTime.now(),


        updatedAt:
        DateTime.now(),


        messages:
        const [],

      );



      state =
      [conversation];



      await _save();


    }




    _sort();



    final latest =
        state.first;



    ref
        .read(currentConversationProvider.notifier)
        .state =
        latest.id;



    ref
        .read(chatProvider.notifier)
        .loadMessages(
      latest.messages,
    );



  }








  Future<void> loadConversations() async {


    final data =
    await StorageService.getJsonList(
      _storageKey,
    );



    state =
        data
            .map(
              (e)=>
              Conversation.fromJson(
                Map<String,dynamic>.from(e),
              ),
        )
            .toList();



  }







  Future<void> _save() async {


    await StorageService.saveJsonList(

      _storageKey,

      state
          .map(
            (e)=>e.toJson(),
      )
          .toList(),

    );


  }







  void _sort(){


    state =
    [...state];



    state.sort((a,b){


      if(a.isPinned != b.isPinned){

        return a.isPinned ? -1 : 1;

      }



      return b.updatedAt
          .compareTo(
          a.updatedAt
      );


    });


  }










  void createConversation(
      String title
      ){



    final conversation =
    Conversation(


      id:
      DateTime.now()
          .millisecondsSinceEpoch
          .toString(),


      title:
      title,


      createdAt:
      DateTime.now(),


      updatedAt:
      DateTime.now(),


      messages:
      const [],


    );





    state =
    [
      conversation,
      ...state,
    ];





    ref
        .read(
        currentConversationProvider.notifier
    )
        .state =
        conversation.id;





    ref
        .read(
        chatProvider.notifier
    )
        .clearChat();




    _sort();



    _save();



  }









  void selectConversation(
      String id
      ){



    ref
        .read(
        currentConversationProvider.notifier
    )
        .state=id;




    final conversation =
    currentConversation(id);




    if(conversation != null){


      ref
          .read(
          chatProvider.notifier
      )
          .loadMessages(
        conversation.messages,
      );


    }



  }









  void addMessage(
      String id,
      ChatMessage message
      ){



    state =
    [

      for(final c in state)


        if(c.id == id)


          c.copyWith(

            updatedAt:
            DateTime.now(),


            messages:
            [
              ...c.messages,
              message,
            ],

          )


        else

          c,

    ];




    _sort();



    _save();



  }








  void deleteConversation(
      String id
      ){


    state =
        state
            .where(
                (c)=>c.id != id
        )
            .toList();



    _sort();


    _save();


  }







  void pinConversation(
      String id
      ){


    state =
    [

      for(final c in state)


        if(c.id == id)


          c.copyWith(
            isPinned:
            !c.isPinned,
          )


        else

          c,


    ];



    _sort();


    _save();


  }








  void renameConversation(
      String id,
      String title
      ){



    state =
    [

      for(final c in state)


        if(c.id == id)

          c.copyWith(
            title:title,
          )


        else

          c,


    ];



    _save();


  }









  Conversation? currentConversation(
      String? id
      ){


    if(id == null){

      return null;

    }



    try{


      return state.firstWhere(
              (c)=>c.id==id
      );


    }
    catch(_){


      return null;


    }


  }








  List<Conversation> search(
      String query
      ){


    if(query.trim().isEmpty){

      return state;

    }




    final q =
    query.toLowerCase();




    return state.where((c){


      return c.title
          .toLowerCase()
          .contains(q)

          ||

          c.messages.any(
                  (m)=>
                  m.text
                      .toLowerCase()
                      .contains(q)
          );


    }).toList();



  }








  Future<void> clearAll() async {


    state=[];


    await StorageService.clear(
      _storageKey,
    );


  }


}