import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/post_model.dart';
import '../services/profile_service.dart';
import '../services/follow_service.dart';
import '../widgets/post_card.dart';
import 'edit_profile_screen.dart';



class ProfileScreen extends StatelessWidget {

  const ProfileScreen({super.key});



  @override
  Widget build(BuildContext context) {


    final user =
        FirebaseAuth.instance.currentUser;



    if(user == null){

      return const Scaffold(

        backgroundColor: Colors.black,

        body: Center(

          child: Text(

            "User not found",

            style: TextStyle(
              color: Colors.white,
            ),

          ),

        ),

      );

    }



    final profileService =
    ProfileService();


    final followService =
    FollowService();





    return Scaffold(

      backgroundColor: Colors.black,


      body: SafeArea(


        child: StreamBuilder<Map<String,dynamic>?>(


          stream:
          profileService.profileStream(),



          builder:
              (context, profileSnapshot){



            if(!profileSnapshot.hasData){


              return const Center(

                child:
                CircularProgressIndicator(),

              );


            }



            final data =
            profileSnapshot.data!;




            return StreamBuilder<List<PostModel>>(


              stream:
              profileService.getMyPosts(),



              builder:
                  (context, postSnapshot){



                final posts =
                    postSnapshot.data ?? [];



                return SingleChildScrollView(


                  child:
                  Column(


                    children: [



                      const SizedBox(
                        height: 25,
                      ),



                      const CircleAvatar(

                        radius: 55,

                        backgroundColor:
                        Color(0xFF222222),


                        child:
                        Icon(

                          Icons.person,

                          size: 55,

                          color:
                          Colors.white,

                        ),

                      ),





                      const SizedBox(
                        height: 20,
                      ),





                      Text(

                        data["name"] ?? "",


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

                        "@${data["username"] ?? ""}",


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

                        data["bio"] ?? "",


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
                              uid: user.uid,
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

                              uid:user.uid,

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
                        height: 30,
                      ),





                      SizedBox(

                        width:
                        double.infinity,

                        height:
                        50,


                        child:
                        Padding(

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal:20,
                          ),


                          child:
                          ElevatedButton(


                            onPressed: (){


                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder:
                                      (_) =>
                                  const EditProfileScreen(),

                                ),

                              );


                            },


                            child:
                            const Text(
                              "Edit Profile",
                            ),


                          ),

                        ),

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

                          "Пока нет постов",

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


                          return PostCard(

                            post:
                            posts[index],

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