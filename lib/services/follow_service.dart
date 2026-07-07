import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';



class FollowService {


  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;


  final FirebaseAuth _auth =
      FirebaseAuth.instance;





  // FOLLOW / UNFOLLOW


  Future<void> toggleFollow({

    required String targetUid,

  }) async {


    final user =
        _auth.currentUser;



    if(user == null){

      throw Exception(
        "User not logged",
      );

    }



    if(user.uid == targetUid){

      return;

    }




    final followingRef = _firestore

        .collection("users")

        .doc(user.uid)

        .collection("following")

        .doc(targetUid);




    final followersRef = _firestore

        .collection("users")

        .doc(targetUid)

        .collection("followers")

        .doc(user.uid);





    final exists =
    await followingRef.get();





    if(exists.exists){



      await followingRef.delete();


      await followersRef.delete();



    }

    else{



      await followingRef.set({

        "createdAt":
        FieldValue.serverTimestamp(),

      });



      await followersRef.set({

        "createdAt":
        FieldValue.serverTimestamp(),

      });



    }



  }








  // CHECK FOLLOW STATUS


  Stream<bool> isFollowing({

    required String targetUid,

  }) {



    final user =
        _auth.currentUser;



    if(user == null){

      return Stream.value(false);

    }



    return _firestore

        .collection("users")

        .doc(user.uid)

        .collection("following")

        .doc(targetUid)

        .snapshots()

        .map(

          (doc)=>doc.exists,

    );


  }







  // FOLLOWERS COUNT


  Stream<int> followersCount({

    required String uid,

  }) {



    return _firestore

        .collection("users")

        .doc(uid)

        .collection("followers")

        .snapshots()

        .map(

          (snap)=>
      snap.docs.length,

    );


  }







  // FOLLOWING COUNT


  Stream<int> followingCount({

    required String uid,

  }) {



    return _firestore

        .collection("users")

        .doc(uid)

        .collection("following")

        .snapshots()

        .map(

          (snap)=>
      snap.docs.length,

    );


  }



}