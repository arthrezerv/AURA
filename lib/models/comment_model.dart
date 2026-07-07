import 'package:cloud_firestore/cloud_firestore.dart';


class CommentModel {

  final String id;

  final String userUid;

  final String userName;

  final String username;

  final String text;

  final Timestamp createdAt;



  CommentModel({

    required this.id,

    required this.userUid,

    required this.userName,

    required this.username,

    required this.text,

    required this.createdAt,

  });




  factory CommentModel.fromFirestore(
      DocumentSnapshot doc,
      ) {


    final data =
    doc.data()
    as Map<String, dynamic>;



    return CommentModel(

      id: doc.id,


      userUid:
      data["userUid"] ?? "",


      userName:
      data["userName"] ?? "",


      username:
      data["username"] ?? "",


      text:
      data["text"] ?? "",


      createdAt:
      data["createdAt"]
          ??
          Timestamp.now(),

    );

  }




  Map<String, dynamic> toMap(){


    return {

      "userUid":
      userUid,


      "userName":
      userName,


      "username":
      username,


      "text":
      text,


      "createdAt":
      createdAt,

    };


  }


}