class MemoryItem {

  final String id;
  final String keyName;
  final String value;
  final DateTime createdAt;


  MemoryItem({

    required this.id,

    required this.keyName,

    required this.value,

    required this.createdAt,

  });



  factory MemoryItem.fromJson(
      Map<String,dynamic> json
      ){

    return MemoryItem(

      id: json["id"],

      keyName: json["keyName"],

      value: json["value"],

      createdAt:
      DateTime.parse(
        json["createdAt"],
      ),

    );

  }




  Map<String,dynamic> toJson(){

    return {

      "id":id,

      "keyName":keyName,

      "value":value,

      "createdAt":
      createdAt.toIso8601String(),

    };

  }

}