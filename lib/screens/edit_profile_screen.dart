import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';



class EditProfileScreen extends StatefulWidget {

  const EditProfileScreen({super.key});


  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();

}





class _EditProfileScreenState
    extends State<EditProfileScreen> {



  final FirebaseAuth _auth =
      FirebaseAuth.instance;


  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;




  final nameController =
  TextEditingController();


  final usernameController =
  TextEditingController();


  final bioController =
  TextEditingController();



  bool loading = true;





  @override
  void initState() {

    super.initState();

    loadProfile();

  }






  Future<void> loadProfile() async {


    final user =
        _auth.currentUser;



    if(user == null){

      return;

    }



    final doc =
    await _firestore

        .collection("users")

        .doc(user.uid)

        .get();



    final data =
    doc.data();



    if(data != null){


      nameController.text =
          data["name"] ?? "";


      usernameController.text =
          data["username"] ?? "";


      bioController.text =
          data["bio"] ?? "";


    }



    setState(() {

      loading = false;

    });


  }







  Future<void> saveProfile() async {


    final user =
        _auth.currentUser;



    if(user == null){

      return;

    }



    await _firestore

        .collection("users")

        .doc(user.uid)

        .update({


      "name":
      nameController.text.trim(),


      "username":
      usernameController.text.trim(),


      "bio":
      bioController.text.trim(),


      "updatedAt":
      FieldValue.serverTimestamp(),


    });




    if(mounted){


      Navigator.pop(context);


    }


  }







  @override
  void dispose(){

    nameController.dispose();

    usernameController.dispose();

    bioController.dispose();

    super.dispose();

  }








  @override
  Widget build(BuildContext context) {


    if(loading){


      return const Scaffold(

        backgroundColor:
        Colors.black,


        body:
        Center(

          child:
          CircularProgressIndicator(),

        ),

      );


    }





    return Scaffold(


      backgroundColor:
      Colors.black,



      appBar:
      AppBar(


        backgroundColor:
        Colors.black,


        elevation:
        0,



        title:
        const Text(

          "Edit Profile",

          style:
          TextStyle(

            color:
            Colors.white,

          ),

        ),



      ),






      body:
      Padding(


        padding:
        const EdgeInsets.all(20),



        child:
        Column(


          children: [




            _field(

              "Name",

              nameController,

            ),




            const SizedBox(
              height: 15,
            ),




            _field(

              "Username",

              usernameController,

            ),





            const SizedBox(
              height: 15,
            ),





            _field(

              "Bio",

              bioController,

              maxLines: 4,

            ),





            const SizedBox(
              height: 30,
            ),






            SizedBox(


              width:
              double.infinity,


              height:
              55,



              child:
              ElevatedButton(


                onPressed:
                saveProfile,



                child:
                const Text(

                  "Save",

                ),



              ),


            )



          ],


        ),


      ),


    );


  }







  Widget _field(

      String hint,

      TextEditingController controller,

      {

        int maxLines = 1,

      }

      ){



    return TextField(


      controller:
      controller,



      maxLines:
      maxLines,



      style:
      const TextStyle(

        color:
        Colors.white,

      ),




      decoration:
      InputDecoration(



        hintText:
        hint,



        hintStyle:
        const TextStyle(

          color:
          Colors.white54,

        ),




        filled:
        true,



        fillColor:
        const Color(
            0xFF111111
        ),




        border:
        OutlineInputBorder(


          borderRadius:
          BorderRadius.circular(15),


          borderSide:
          BorderSide.none,


        ),



      ),


    );


  }



}