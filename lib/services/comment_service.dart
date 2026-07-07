import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/comment_model.dart';



class CommentService {


  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;


  final FirebaseAuth _auth =
      FirebaseAuth.instance;




  // ==============================
  // ADD COMMENT
  // ==============================


  Future<void> addComment({

    required String postId,

    required String text,

  }) async {



    final user =
        _auth.currentUser;



    if (user == null) {

      throw Exception(
        "User not logged in",
      );

    }



    if (text.trim().isEmpty) {

      throw Exception(
        "Comment is empty",
      );

    }




    final userDoc =
    await _firestore
        .collection("users")
        .doc(user.uid)
        .get();



    if (!userDoc.exists) {

      throw Exception(
        "User profile not found",
      );

    }



    final userData =
    userDoc.data()
    as Map<String, dynamic>;





    await _firestore
        .collection("posts")
        .doc(postId)
        .collection("comments")
        .add({


      "userUid":
      user.uid,


      "userName":
      userData["name"] ?? "",


      "username":
      userData["username"] ?? "",


      "text":
      text.trim(),


      "createdAt":
      FieldValue.serverTimestamp(),


    });





    // увеличиваем счётчик комментариев


    await _firestore
        .collection("posts")
        .doc(postId)
        .update({

      "comments":
      FieldValue.increment(1),

    });



  }






  // ==============================
  // GET COMMENTS
  // ==============================


  Stream<List<CommentModel>> getComments(
      String postId,
      ) {


    return _firestore

        .collection("posts")

        .doc(postId)

        .collection("comments")

        .orderBy(
      "createdAt",
      descending: true,
    )

        .snapshots()

        .map((snapshot) {


      return snapshot.docs

          .map(

            (doc) =>
            CommentModel.fromFirestore(doc),

      )

          .toList();


    });


  }






  // ==============================
  // DELETE COMMENT
  // ==============================


  Future<void> deleteComment({

    required String postId,

    required String commentId,

  }) async {



    await _firestore

        .collection("posts")

        .doc(postId)

        .collection("comments")

        .doc(commentId)

        .delete();




    await _firestore

        .collection("posts")

        .doc(postId)

        .update({

      "comments":
      FieldValue.increment(-1),

    });



  }


}