import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class FeedService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth _auth =
      FirebaseAuth.instance;



  Stream<QuerySnapshot> getPersonalFeed() {

    final user = _auth.currentUser;


    if (user == null) {
      return const Stream.empty();
    }


    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('following')
        .snapshots()
        .asyncMap((snapshot) async {


      List<String> users = [];


      for (var doc in snapshot.docs) {
        users.add(doc.id);
      }


      // добавляем свои посты
      users.add(user.uid);



      if (users.length <= 10) {

        return await _firestore
            .collection('posts')
            .where(
          'ownerUid',
          whereIn: users,
        )
            .orderBy(
          'createdAt',
          descending: true,
        )
            .get();

      }



      List<QueryDocumentSnapshot> allPosts = [];



      for (int i = 0; i < users.length; i += 10) {


        final chunk = users.sublist(
          i,
          i + 10 > users.length
              ? users.length
              : i + 10,
        );



        final result =
        await _firestore
            .collection('posts')
            .where(
          'ownerUid',
          whereIn: chunk,
        )
            .orderBy(
          'createdAt',
          descending: true,
        )
            .get();



        allPosts.addAll(result.docs);

      }



      allPosts.sort((a, b) {

        Timestamp aTime =
        a['createdAt'];

        Timestamp bTime =
        b['createdAt'];


        return bTime.compareTo(aTime);

      });



      return _FeedSnapshot(allPosts);


    });


  }




  Stream<QuerySnapshot> getGlobalFeed() {

    return _firestore
        .collection('posts')
        .orderBy(
      'createdAt',
      descending: true,
    )
        .snapshots();

  }




  Stream<QuerySnapshot> getUserPosts(String uid) {


    return _firestore
        .collection('posts')
        .where(
      'ownerUid',
      isEqualTo: uid,
    )
        .orderBy(
      'createdAt',
      descending: true,
    )
        .snapshots();


  }

}




class _FeedSnapshot extends QuerySnapshot {


  final List<QueryDocumentSnapshot> _documents;


  _FeedSnapshot(this._documents);



  @override
  List<QueryDocumentSnapshot> get docs =>
      _documents;

}