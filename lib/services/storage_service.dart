import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';


class StorageService {


  final FirebaseStorage _storage =
      FirebaseStorage.instance;



  Future<String> uploadPostImage(
      File image,
      ) async {


    final user =
        FirebaseAuth.instance.currentUser;



    if (user == null) {

      throw Exception(
        "User not logged in",
      );

    }



    final fileName =
    DateTime.now()
        .millisecondsSinceEpoch
        .toString();



    final ref =
    _storage
        .ref()
        .child(
      "posts/${user.uid}/$fileName.jpg",
    );



    await ref.putFile(image);



    final url =
    await ref.getDownloadURL();



    return url;

  }

}