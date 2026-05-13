import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {

  final String username;
  final String userImage;
  final String postImage;
  final String caption;
  final String likes;
  

  const PostWidget({
    super.key,
    required this.username,
    required this.userImage,
    required this.postImage,
    required this.caption,
    required this.likes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        // TOP USER INFO
        ListTile(

          leading: CircleAvatar(
            backgroundImage: NetworkImage(userImage),
          ),

          title: Text(
            username,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          trailing: const Icon(
            Icons.more_vert,
            color: Colors.white,
          ),
        ),

        // POST IMAGE
        Image.network(
          postImage,
          height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

      // ACTION ICONS
Padding(
  padding: const EdgeInsets.all(10),

  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      // ICON ROW
      Row(
        children: [

          Icon(
            Icons.favorite_border,
            color: Colors.white,
          ),

          SizedBox(width: 15),

          Icon(
            Icons.chat_bubble_outline,
            color: Colors.white,
          ),

          SizedBox(width: 15),

          Icon(
            Icons.send,
            color: Colors.white,
          ),
        ],
      ),

      SizedBox(height: 10),

      // LIKES
      Text(
        '$likes likes',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),

      SizedBox(height: 5),

      // CAPTION
      RichText(
        text: TextSpan(
          children: [

            // TextSpan(
              // text: '$username ',
            //   style: const TextStyle(
            //     color: Colors.white,
            //     fontWeight: FontWeight.bold,
            //     fontSize: 15
            //   ),
            // ),

            TextSpan(
              text: caption,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
),



      ],
    );
  }
}