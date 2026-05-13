import 'package:flutter/material.dart';
import 'package:instagram/widget/story_widget.dart';
import 'package:instagram/widget/post_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.black,

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.black,

        // Left Icon
        leading: const Icon(
          Icons.add,
          color: Colors.white,
        ),

        // Center Title
        centerTitle: true,
        title: const Text(
          'Instagram',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Right Icon
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.favorite_border,
              color: Colors.white,
            ),
          ),
        ],
      ),

      // BODY
      body: SingleChildScrollView(
        child: Column(
          children: [

            // STORIES SECTION
            SizedBox(
              height: 130,

              child: ListView(
                scrollDirection: Axis.horizontal,

                children: [

                  StoryWidget(
                    image:
                        'https://images.unsplash.com/photo-1554966428-fff3d7016132?q=80&w=832&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    name: 'Your Story',
                    isMyStory: true,
                  ),

                  StoryWidget(
                    image:
                        'https://plus.unsplash.com/premium_photo-1688350808212-4e6908a03925?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    name: 'User',
                  ),

                  StoryWidget(
                    image:
                        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
                    name: 'User',
                  ),

                  StoryWidget(
                    image:
                        'https://plus.unsplash.com/premium_photo-1688350808212-4e6908a03925?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    name: 'User',
                  ),

                  StoryWidget(
                    image:
                        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
                    name: 'User',
                  ),

                  StoryWidget(
                    image:
                        'https://plus.unsplash.com/premium_photo-1688350808212-4e6908a03925?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    name: 'User',
                  ),

                  StoryWidget(
                    image:
                        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
                    name: 'User',
                  ),
                ],
              ),
            ),

            // POSTS
            const PostWidget(
              username: 'User',
              userImage:
                  'https://plus.unsplash.com/premium_photo-1688350808212-4e6908a03925?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              postImage:
                  'https://plus.unsplash.com/premium_photo-1778445930650-f41eaf5b5678?q=80&w=714&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              likes: '100K',
              caption: ' Us against the world ❤️',
            ),

            const PostWidget(
              username: 'User',
              userImage:
                  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
              postImage:
                  'https://images.unsplash.com/photo-1778274632388-70dd7b2d2eed?q=80&w=669&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              likes: '12K',
              caption: 'Built different ✨🖤',
            ),

            const PostWidget(
              username: 'User',
              userImage:
                  'https://plus.unsplash.com/premium_photo-1688350808212-4e6908a03925?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              postImage:
                  'https://images.unsplash.com/photo-1778553243941-5c1376e2e6d4?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              likes: '130K',
              caption: 'Nature at its best 🌿',
            ),

            const PostWidget(
              username: 'User',
              userImage:
                  'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
              postImage:
                  'https://images.unsplash.com/photo-1778553244203-f8bac602425c?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              likes: '10K',
              caption: 'Beautiful View 😍',
            ),
          ],
        ),
      ),
    );
  }
}