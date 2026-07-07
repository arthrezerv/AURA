import 'package:flutter/material.dart';

import '../models/comment_model.dart';
import '../services/comment_service.dart';
import '../utils/time_formatter.dart';



class CommentsScreen extends StatefulWidget {

  final String postId;


  const CommentsScreen({

    super.key,

    required this.postId,

  });



  @override
  State<CommentsScreen> createState() =>
      _CommentsScreenState();

}





class _CommentsScreenState
    extends State<CommentsScreen> {


  final TextEditingController _controller =
  TextEditingController();


  final CommentService _service =
  CommentService();



  bool isSending = false;





  Future<void> sendComment() async {


    final text =
    _controller.text.trim();



    if (text.isEmpty) {

      return;

    }



    setState(() {

      isSending = true;

    });



    try {


      await _service.addComment(

        postId: widget.postId,

        text: text,

      );



      _controller.clear();



    } catch(e){



      if(mounted){

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(

            content:
            Text(
              "Ошибка: $e",
            ),

          ),

        );

      }


    }


    finally{


      if(mounted){

        setState(() {

          isSending = false;

        });

      }


    }


  }





  @override
  void dispose(){

    _controller.dispose();

    super.dispose();

  }





  @override
  Widget build(BuildContext context) {


    return Scaffold(

      backgroundColor:
      Colors.black,



      appBar: AppBar(

        backgroundColor:
        Colors.black,

        elevation: 0,


        title:
        const Text(

          "Комментарии",

          style:
          TextStyle(

            color:
            Colors.white,

          ),

        ),

      ),




      body: Column(


        children: [



          Expanded(


            child:
            StreamBuilder<List<CommentModel>>(


              stream:
              _service.getComments(
                widget.postId,
              ),



              builder:
                  (context, snapshot){



                if(snapshot.connectionState ==
                    ConnectionState.waiting){


                  return const Center(

                    child:
                    CircularProgressIndicator(),

                  );


                }




                if(!snapshot.hasData ||
                    snapshot.data!.isEmpty){


                  return const Center(

                    child:
                    Text(

                      "Комментариев пока нет",

                      style:
                      TextStyle(

                        color:
                        Colors.white54,

                      ),

                    ),

                  );


                }




                final comments =
                snapshot.data!;




                return ListView.builder(


                  padding:
                  const EdgeInsets.all(16),



                  itemCount:
                  comments.length,



                  itemBuilder:
                      (context,index){



                    final comment =
                    comments[index];




                    return Container(


                      margin:
                      const EdgeInsets.only(

                        bottom:
                        12,

                      ),



                      child:
                      Row(


                        crossAxisAlignment:
                        CrossAxisAlignment.start,



                        children: [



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




                          const SizedBox(
                            width:10,
                          ),




                          Expanded(


                            child:
                            Column(


                              crossAxisAlignment:
                              CrossAxisAlignment.start,



                              children: [



                                Text(

                                  comment.userName,

                                  style:
                                  const TextStyle(

                                    color:
                                    Colors.white,

                                    fontWeight:
                                    FontWeight.bold,

                                  ),

                                ),



                                Text(

                                  comment.text,

                                  style:
                                  const TextStyle(

                                    color:
                                    Colors.white70,

                                  ),

                                ),



                                const SizedBox(
                                  height:4,
                                ),



                                Text(

                                  TimeFormatter.format(
                                    comment.createdAt,
                                  ),


                                  style:
                                  const TextStyle(

                                    color:
                                    Colors.white38,

                                    fontSize:12,

                                  ),

                                ),


                              ],

                            ),

                          ),


                        ],

                      ),

                    );


                  },


                );


              },


            ),

          ),






          Container(

            padding:
            const EdgeInsets.all(12),



            child:
            Row(


              children: [



                Expanded(


                  child:
                  TextField(


                    controller:
                    _controller,



                    style:
                    const TextStyle(

                      color:
                      Colors.white,

                    ),



                    decoration:
                    InputDecoration(


                      hintText:
                      "Написать комментарий...",



                      hintStyle:
                      const TextStyle(

                        color:
                        Colors.white54,

                      ),



                      filled:
                      true,



                      fillColor:
                      Color(0xFF111111),



                      border:
                      OutlineInputBorder(

                        borderRadius:
                        BorderRadius.circular(20),

                        borderSide:
                        BorderSide.none,

                      ),

                    ),


                  ),

                ),




                IconButton(


                  onPressed:
                  isSending
                      ?
                  null
                      :
                  sendComment,



                  icon:
                  const Icon(

                    Icons.send,

                    color:
                    Colors.white,

                  ),


                ),


              ],

            ),

          ),


        ],

      ),


    );


  }


}