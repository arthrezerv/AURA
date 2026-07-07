import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/post_model.dart';

class PostService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;


  // ==============================
  // CREATE POST
  // ==============================

  Future<void> createPost({
    required String text,
    List<String> images = const [],
  }) async {

    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        "User not logged in",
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
        .add({

      "ownerUid": user.uid,

      "ownerName":
      userData["name"] ?? "",

      "username":
      userData["username"] ?? "",

      "ownerPhoto":
      userData["photoUrl"] ?? "",


      "text": text,


      "images": images,


      "likes": 0,

      "comments": 0,

      "views": 0,

      "shares": 0,


      "createdAt":
      FieldValue.serverTimestamp(),


      "updatedAt":
      FieldValue.serverTimestamp(),

    });
  }



  // ==============================
  // GET FEED
  // ==============================


  Stream<List<PostModel>> getPosts(){

    return _firestore
        .collection("posts")
        .orderBy(
      "createdAt",
      descending: true,
    )
        .snapshots()
        .map(
          (snapshot){

        return snapshot.docs
            .map(
              (doc)=>
              PostModel.fromFirestore(doc),
        )
            .toList();

      },
    );
  }




  // ==============================
  // GET SINGLE POST
  // ==============================


  Stream<PostModel> getPost(
      String postId,
      ){

    return _firestore
        .collection("posts")
        .doc(postId)
        .snapshots()
        .map(
          (doc)=>
          PostModel.fromFirestore(doc),
    );
  }





  // ==============================
  // DELETE POST
  // ==============================


  Future<void> deletePost(
      String postId,
      ) async {

    await _firestore
        .collection("posts")
        .doc(postId)
        .delete();

  }





  // ==============================
  // UPDATE POST
  // ==============================


  Future<void> updatePost({

    required String postId,

    required String text,

  }) async {


    await _firestore
        .collection("posts")
        .doc(postId)
        .update({

      "text": text,

      "updatedAt":
      FieldValue.serverTimestamp(),

    });

  }





  // ==============================
  // LIKE SYSTEM
  // ==============================


  Future<void> toggleLike({

    required String postId,

  }) async {


    final user =
        _auth.currentUser;


    if(user == null){

      throw Exception(
        "User not logged",
      );

    }



    final likeRef =
    _firestore
        .collection("posts")
        .doc(postId)
        .collection("likes")
        .doc(user.uid);



    final likeDoc =
    await likeRef.get();



    if(likeDoc.exists){


      await likeRef.delete();


      await _firestore
          .collection("posts")
          .doc(postId)
          .update({

        "likes":
        FieldValue.increment(-1),

      });


    }

    else{


      await likeRef.set({

        "uid": user.uid,

        "createdAt":
        FieldValue.serverTimestamp(),

      });



      await _firestore
          .collection("posts")
          .doc(postId)
          .update({

        "likes":
        FieldValue.increment(1),

      });


    }

  }





  // ==============================
  // CHECK LIKE
  // ==============================


  Stream<bool> isLiked(
      String postId,
      ){

    final user =
        _auth.currentUser;


    if(user == null){

      return Stream.value(false);

    }


    return _firestore
        .collection("posts")
        .doc(postId)
        .collection("likes")
        .doc(user.uid)
        .snapshots()
        .map(
          (doc)=>doc.exists,
    );

  }





  // ==============================
  // ADD VIEW
  // ==============================


  Future<void> addView(
      String postId,
      ) async {


    await _firestore
        .collection("posts")
        .doc(postId)
        .update({

      "views":
      FieldValue.increment(1),

    });


  }

}