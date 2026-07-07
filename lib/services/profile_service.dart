import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/post_model.dart';



class ProfileService {


  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;


  final FirebaseAuth _auth =
      FirebaseAuth.instance;





  // POSTS CURRENT USER

  Stream<List<PostModel>> getMyPosts() {


    final user =
        _auth.currentUser;



    if(user == null){

      return Stream.value([]);

    }



    return _firestore

        .collection("posts")

        .where(
      "ownerUid",
      isEqualTo: user.uid,
    )

        .snapshots()

        .map((snapshot){


      final posts =
      snapshot.docs

          .map(
            (doc) =>
            PostModel.fromFirestore(doc),
      )

          .toList();



      posts.sort(

            (a,b)=>
            b.createdAt.compareTo(
              a.createdAt,
            ),

      );



      return posts;


    });


  }







  // PROFILE REALTIME STREAM

  Stream<Map<String,dynamic>?> profileStream(){


    final user =
        _auth.currentUser;



    if(user == null){

      return Stream.value(null);

    }



    return _firestore

        .collection("users")

        .doc(user.uid)

        .snapshots()

        .map((doc){


      if(!doc.exists){

        return null;

      }



      return doc.data();


    });


  }





}