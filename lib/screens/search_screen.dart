import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'user_profile_screen.dart';



class SearchScreen extends StatefulWidget {

  const SearchScreen({super.key});


  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();

}





class _SearchScreenState extends State<SearchScreen> {


  final TextEditingController _controller =
  TextEditingController();


  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;



  String searchText = "";





  Stream<QuerySnapshot> searchUsers(){


    if(searchText.isEmpty){

      return const Stream.empty();

    }



    return _firestore

        .collection("users")

        .where(

      "username",

      isGreaterThanOrEqualTo: searchText,

      isLessThan:
      "${searchText}z",

    )

        .snapshots();


  }






  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor:
      Colors.black,



      body:
      SafeArea(


        child:
        Padding(


          padding:
          const EdgeInsets.all(18),



          child:
          Column(


            children: [



              TextField(


                controller:
                _controller,



                onChanged: (value){


                  setState(() {

                    searchText =
                        value.toLowerCase();

                  });


                },



                style:
                const TextStyle(

                  color:
                  Colors.white,

                ),




                decoration:
                InputDecoration(


                  hintText:
                  "Search users...",


                  hintStyle:
                  const TextStyle(

                    color:
                    Colors.white54,

                  ),



                  prefixIcon:
                  const Icon(

                    Icons.search,

                    color:
                    Colors.white54,

                  ),



                  filled:
                  true,



                  fillColor:
                  const Color(
                      0xFF1C1C1E
                  ),



                  border:
                  OutlineInputBorder(


                    borderRadius:
                    BorderRadius.circular(18),


                    borderSide:
                    BorderSide.none,


                  ),


                ),


              ),





              const SizedBox(
                height: 20,
              ),





              Expanded(


                child:
                StreamBuilder<QuerySnapshot>(


                  stream:
                  searchUsers(),



                  builder:
                      (context,snapshot){



                    if(searchText.isEmpty){


                      return const Center(

                        child:
                        Text(

                          "Search people",

                          style:
                          TextStyle(

                            color:
                            Colors.white54,

                          ),

                        ),

                      );


                    }




                    if(snapshot.connectionState ==
                        ConnectionState.waiting){


                      return const Center(

                        child:
                        CircularProgressIndicator(),

                      );


                    }




                    final users =
                        snapshot.data?.docs ?? [];




                    if(users.isEmpty){


                      return const Center(

                        child:
                        Text(

                          "No users found",

                          style:
                          TextStyle(

                            color:
                            Colors.white54,

                          ),

                        ),

                      );


                    }




                    return ListView.builder(


                      itemCount:
                      users.length,



                      itemBuilder:
                          (context,index){



                        final data =
                        users[index].data()
                        as Map<String,dynamic>;



                        final uid =
                            users[index].id;




                        return ListTile(



                          leading:
                          const CircleAvatar(


                            backgroundColor:
                            Color(0xFF222222),


                            child:
                            Icon(

                              Icons.person,

                              color:
                              Colors.white,

                            ),


                          ),





                          title:
                          Text(


                            data["name"] ?? "",


                            style:
                            const TextStyle(

                              color:
                              Colors.white,

                            ),


                          ),





                          subtitle:
                          Text(


                            "@${data["username"] ?? ""}",


                            style:
                            const TextStyle(

                              color:
                              Colors.white54,

                            ),


                          ),





                          onTap: (){


                            Navigator.push(


                              context,


                              MaterialPageRoute(


                                builder:
                                    (_) =>

                                    UserProfileScreen(

                                      uid:
                                      uid,

                                    ),


                              ),


                            );


                          },


                        );


                      },


                    );



                  },


                ),


              ),



            ],


          ),


        ),


      ),


    );


  }



}