import 'package:flutter/material.dart';

import '../models/post_model.dart';
import '../services/post_service.dart';
import '../utils/time_formatter.dart';
import '../screens/comments_screen.dart';



class PostCard extends StatelessWidget {

  final PostModel post;


  const PostCard({

    super.key,

    required this.post,

  });



  @override
  Widget build(BuildContext context) {


    final postService =
    PostService();



    return Container(


      margin:
      const EdgeInsets.symmetric(

        horizontal: 12,

        vertical: 8,

      ),



      padding:
      const EdgeInsets.all(14),



      decoration:
      BoxDecoration(


        color:
        const Color(0xFF111111),



        borderRadius:
        BorderRadius.circular(18),


      ),



      child:
      Column(


        crossAxisAlignment:
        CrossAxisAlignment.start,



        children: [




          // AUTHOR


          Row(

            children: [



              const CircleAvatar(

                radius: 22,

                backgroundColor:
                Color(0xFF222222),


                child:
                Icon(

                  Icons.person,

                  color:
                  Colors.white,

                ),

              ),




              const SizedBox(
                width: 12,
              ),




              Expanded(


                child:
                Column(


                  crossAxisAlignment:
                  CrossAxisAlignment.start,



                  children: [



                    Text(

                      post.ownerName,


                      style:
                      const TextStyle(


                        color:
                        Colors.white,


                        fontWeight:
                        FontWeight.bold,


                        fontSize:
                        16,


                      ),

                    ),




                    Text(

                      "@${post.username}",


                      style:
                      const TextStyle(

                        color:
                        Colors.white54,


                        fontSize:
                        13,

                      ),

                    ),


                  ],


                ),

              ),




              Text(

                TimeFormatter.format(
                  post.createdAt,
                ),


                style:
                const TextStyle(

                  color:
                  Colors.white38,


                  fontSize:
                  12,

                ),

              ),


            ],

          ),






          const SizedBox(
            height: 16,
          ),






          // TEXT


          if(post.text.isNotEmpty)

            Text(


              post.text,


              style:
              const TextStyle(


                color:
                Colors.white,


                fontSize:
                16,


                height:
                1.4,


              ),


            ),






          // IMAGES


          if(post.images.isNotEmpty)

            Padding(

              padding:
              const EdgeInsets.only(
                top: 15,
              ),


              child:
              ClipRRect(


                borderRadius:
                BorderRadius.circular(16),



                child:
                Image.network(


                  post.images.first,


                  height:
                  260,


                  width:
                  double.infinity,


                  fit:
                  BoxFit.cover,



                ),


              ),


            ),






          const SizedBox(
            height: 15,
          ),






          // ACTIONS


          Row(


            children: [




              // LIKE


              StreamBuilder<bool>(


                stream:
                postService.isLiked(
                  post.id,
                ),



                builder:
                    (context, snapshot){



                  final liked =
                      snapshot.data ??
                          false;




                  return InkWell(


                    onTap: (){


                      postService.toggleLike(

                        postId:
                        post.id,

                      );


                    },



                    child:
                    Row(


                      children: [



                        Icon(


                          liked
                              ?
                          Icons.favorite
                              :
                          Icons.favorite_border,



                          color:

                          liked
                              ?
                          Colors.red
                              :
                          Colors.white,


                        ),




                        const SizedBox(
                          width: 6,
                        ),




                        Text(


                          post.likes.toString(),



                          style:
                          const TextStyle(

                            color:
                            Colors.white,

                          ),


                        ),


                      ],


                    ),


                  );


                },

              ),





              const SizedBox(
                width: 25,
              ),






              // COMMENTS



              InkWell(


                onTap: (){


                  Navigator.push(


                    context,


                    MaterialPageRoute(


                      builder:
                          (context) =>

                          CommentsScreen(

                            postId:
                            post.id,

                          ),


                    ),


                  );


                },



                child:
                Row(


                  children: [



                    const Icon(

                      Icons.chat_bubble_outline,

                      color:
                      Colors.white,

                    ),




                    const SizedBox(
                      width: 6,
                    ),




                    Text(

                      post.comments.toString(),



                      style:
                      const TextStyle(

                        color:
                        Colors.white,

                      ),


                    ),



                  ],


                ),


              ),






              const Spacer(),






              IconButton(


                onPressed: () {},



                icon:
                const Icon(

                  Icons.share_outlined,

                  color:
                  Colors.white,

                ),


              ),


            ],

          ),


        ],


      ),


    );


  }


}