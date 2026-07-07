import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/feed_service.dart';
import '../widgets/post_card.dart';


class FeedScreen extends StatelessWidget {

  FeedScreen({super.key});


  final FeedService _feedService = FeedService();



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: SafeArea(

        child: StreamBuilder<QuerySnapshot>(

          stream: _feedService.getPersonalFeed(),

          builder: (context, snapshot) {


            if (snapshot.connectionState ==
                ConnectionState.waiting) {

              return const Center(
                child: CircularProgressIndicator(),
              );

            }



            if (!snapshot.hasData ||
                snapshot.data!.docs.isEmpty) {

              return Center(

                child: Column(

                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [

                    const Icon(
                      Icons.people_outline,
                      color: Colors.white54,
                      size: 70,
                    ),


                    const SizedBox(height: 20),


                    const Text(

                      "Ваша лента пока пустая",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),

                    ),


                    const SizedBox(height: 10),


                    Text(

                      "Подпишитесь на пользователей,\nчтобы видеть их посты",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 15,
                      ),

                    ),

                  ],

                ),

              );

            }



            final posts = snapshot.data!.docs;



            return ListView.builder(

              padding:
              const EdgeInsets.only(top: 10),

              itemCount: posts.length,


              itemBuilder: (context, index) {


                final post =
                posts[index];


                return PostCard(

                  postId: post.id,

                  data:
                  post.data()
                  as Map<String, dynamic>,

                );

              },

            );

          },

        ),

      ),

    );

  }

}