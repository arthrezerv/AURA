import 'package:flutter/material.dart';

import 'activity_screen.dart';
import 'create_post_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

import '../models/post_model.dart';
import '../services/post_service.dart';
import '../widgets/post_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}



class _HomeScreenState extends State<HomeScreen> {

  int currentIndex = 0;


  late final List<Widget> pages = [

    const HomeFeed(),

    const SearchScreen(),

    const CreatePostScreen(),

    const ActivityScreen(),

    const ProfileScreen(),

  ];



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,


      appBar: AppBar(

        backgroundColor: Colors.black,

        elevation: 0,

        automaticallyImplyLeading: false,


        title: const Text(

          "AURA",

          style: TextStyle(

            color: Colors.white,

            fontWeight: FontWeight.bold,

            fontSize: 30,

          ),

        ),


        actions: const [


          Padding(

            padding: EdgeInsets.only(right: 18),

            child: Icon(

              Icons.notifications_none,

              color: Colors.white,

            ),

          ),



          Padding(

            padding: EdgeInsets.only(right: 18),

            child: Icon(

              Icons.chat_bubble_outline,

              color: Colors.white,

            ),

          ),


        ],

      ),



      body: pages[currentIndex],



      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.black,


        type:
        BottomNavigationBarType.fixed,


        currentIndex:
        currentIndex,


        selectedItemColor:
        Colors.white,


        unselectedItemColor:
        Colors.grey,


        showSelectedLabels:
        false,


        showUnselectedLabels:
        false,



        onTap: (index) {


          setState(() {

            currentIndex = index;

          });


        },



        items: const [


          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label: "",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.search),

            label: "",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.add_box_outlined),

            label: "",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.favorite_border),

            label: "",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.person_outline),

            label: "",

          ),


        ],

      ),

    );

  }

}






class HomeFeed extends StatelessWidget {

  const HomeFeed({super.key});



  @override
  Widget build(BuildContext context) {


    return StreamBuilder<List<PostModel>>(


      stream:
      PostService().getPosts(),



      builder:
          (context, snapshot) {



        if (snapshot.connectionState ==
            ConnectionState.waiting) {


          return const Center(

            child:
            CircularProgressIndicator(),

          );


        }




        if (snapshot.hasError) {


          return Center(

            child: Text(

              "Ошибка: ${snapshot.error}",


              style:
              const TextStyle(

                color: Colors.white,

              ),

            ),

          );


        }




        if (!snapshot.hasData ||
            snapshot.data!.isEmpty) {



          return const Center(

            child: Text(

              "Пока нет публикаций",


              style:
              TextStyle(

                color: Colors.white,

              ),

            ),

          );


        }




        final posts =
        snapshot.data!;




        return ListView.builder(


          padding:
          const EdgeInsets.only(

            top: 10,

            bottom: 20,

          ),



          itemCount:
          posts.length,



          itemBuilder:
              (context, index) {


            return PostCard(

              post:
              posts[index],

            );


          },

        );


      },

    );


  }

}