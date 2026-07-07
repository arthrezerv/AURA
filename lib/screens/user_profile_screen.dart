import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/post_model.dart';
import '../services/follow_service.dart';
import '../widgets/post_card.dart';



class UserProfileScreen extends StatelessWidget {

  final String uid;


  const UserProfileScreen({

    super.key,

    required this.uid,

  });



  @override
  Widget build(BuildContext context) {


    final firestore =
        FirebaseFirestore.instance;


    final followService =
    FollowService();





    return Scaffold(

      backgroundColor:
      Colors.black,



      body:
      SafeArea(


        child:
        StreamBuilder<DocumentSnapshot>(


          stream:
          firestore

              .collection("users")

              .doc(uid)

              .snapshots(),



          builder:
              (context, userSnapshot){



            if(!userSnapshot.hasData){


              return const Center(

                child:
                CircularProgressIndicator(),

              );


            }




            final userData =
            userSnapshot.data!.data()
            as Map<String,dynamic>;





            return StreamBuilder<QuerySnapshot>(


              stream:
              firestore

                  .collection("posts")

                  .where(

                "ownerUid",

                isEqualTo: uid,

              )

                  .snapshots(),



              builder:
                  (context, postSnapshot){



                final posts =
                    postSnapshot.data?.docs ?? [];





                return SingleChildScrollView(


                  child:
                  Column(


                    children: [



                      const SizedBox(
                        height: 25,
                      ),




                      const CircleAvatar(

                        radius:
                        55,


                        backgroundColor:
                        Color(0xFF222222),



                        child:
                        Icon(

                          Icons.person,

                          size:
                          55,

                          color:
                          Colors.white,

                        ),

                      ),





                      const SizedBox(
                        height: 20,
                      ),





                      Text(

                        userData["name"] ?? "",


                        style:
                        const TextStyle(

                          color:
                          Colors.white,

                          fontSize:
                          28,

                          fontWeight:
                          FontWeight.bold,

                        ),

                      ),





                      const SizedBox(
                        height: 5,
                      ),





                      Text(

                        "@${userData["username"] ?? ""}",


                        style:
                        const TextStyle(

                          color:
                          Colors.white54,

                          fontSize:
                          17,

                        ),

                      ),





                      const SizedBox(
                        height: 10,
                      ),





                      Text(

                        userData["bio"] ?? "",


                        style:
                        const TextStyle(

                          color:
                          Colors.white70,

                        ),

                      ),





                      const SizedBox(
                        height: 25,
                      ),






                      Row(

                        mainAxisAlignment:
                        MainAxisAlignment.spaceEvenly,


                        children: [



                          _stat(

                            posts.length,

                            "Posts",

                          ),





                          StreamBuilder<int>(


                            stream:
                            followService.followersCount(

                              uid: uid,

                            ),



                            builder:
                                (context,snapshot){



                              return _stat(

                                snapshot.data ?? 0,

                                "Followers",

                              );


                            },


                          ),





                          StreamBuilder<int>(


                            stream:
                            followService.followingCount(

                              uid: uid,

                            ),



                            builder:
                                (context,snapshot){



                              return _stat(

                                snapshot.data ?? 0,

                                "Following",

                              );


                            },


                          ),



                        ],


                      ),





                      const SizedBox(
                        height: 25,
                      ),






                      StreamBuilder<bool>(


                        stream:
                        followService.isFollowing(

                          targetUid: uid,

                        ),



                        builder:
                            (context,snapshot){



                          final following =
                              snapshot.data ?? false;




                          return SizedBox(

                            width:
                            250,


                            height:
                            50,



                            child:
                            ElevatedButton(


                              onPressed: () async {


                                await followService
                                    .toggleFollow(

                                  targetUid: uid,

                                );


                              },



                              child:
                              Text(

                                following

                                    ?
                                "Following"

                                    :
                                "Follow",

                              ),



                            ),


                          );



                        },


                      ),





                      const SizedBox(
                        height: 20,
                      ),





                      const Divider(

                        color:
                        Colors.white12,

                      ),





                      posts.isEmpty


                          ?


                      const Padding(

                        padding:
                        EdgeInsets.all(40),


                        child:
                        Text(

                          "Нет постов",

                          style:
                          TextStyle(

                            color:
                            Colors.white54,

                          ),

                        ),

                      )



                          :



                      ListView.builder(


                        shrinkWrap:
                        true,


                        physics:
                        const NeverScrollableScrollPhysics(),



                        itemCount:
                        posts.length,



                        itemBuilder:
                            (context,index){


                          final post =
                          PostModel.fromFirestore(

                              posts[index]

                          );



                          return PostCard(

                            post:
                            post,

                          );


                        },

                      ),



                    ],


                  ),


                );



              },


            );



          },


        ),


      ),


    );


  }






  Widget _stat(

      int value,

      String title,

      ){


    return Column(

      children: [


        Text(

          value.toString(),


          style:
          const TextStyle(

            color:
            Colors.white,

            fontSize:
            22,

            fontWeight:
            FontWeight.bold,

          ),


        ),



        const SizedBox(
          height: 5,
        ),



        Text(

          title,


          style:
          const TextStyle(

            color:
            Colors.white54,

          ),


        ),


      ],

    );


  }



}