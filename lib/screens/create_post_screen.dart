import 'package:flutter/material.dart';

import '../services/post_service.dart';


class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() =>
      _CreatePostScreenState();
}



class _CreatePostScreenState
    extends State<CreatePostScreen> {


  final TextEditingController _textController =
  TextEditingController();


  final PostService _postService =
  PostService();


  bool isLoading = false;



  Future<void> createPost() async {


    final text =
    _textController.text.trim();


    if (text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
          Text("Введите текст поста"),
        ),

      );

      return;

    }



    setState(() {

      isLoading = true;

    });



    try {


      await _postService.createPost(

        text: text,

      );



      _textController.clear();



      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          const SnackBar(

            content:
            Text(
              "Пост опубликован 🚀",
            ),

          ),

        );


      }


    } catch (e) {


      if (mounted) {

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


    finally {


      if (mounted) {

        setState(() {

          isLoading = false;

        });

      }


    }

  }




  @override
  void dispose() {

    _textController.dispose();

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

          "Create Post",

          style:
          TextStyle(

            color:
            Colors.white,

          ),

        ),



      ),




      body: Padding(

        padding:
        const EdgeInsets.all(20),


        child:
        Column(

          children: [



            TextField(

              controller:
              _textController,


              maxLines:
              6,


              style:
              const TextStyle(

                color:
                Colors.white,

              ),



              decoration:
              InputDecoration(

                hintText:
                "Что нового?",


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
                  BorderRadius.circular(
                      16
                  ),

                  borderSide:
                  BorderSide.none,

                ),


              ),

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
                isLoading
                    ?
                null
                    :
                createPost,



                child:
                isLoading

                    ?

                const CircularProgressIndicator()

                    :

                const Text(
                  "Опубликовать",
                ),


              ),

            ),



          ],


        ),

      ),

    );


  }


}