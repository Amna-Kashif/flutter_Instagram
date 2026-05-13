import 'package:flutter/material.dart';

class NoteWidget extends StatelessWidget {
  const NoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,

      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [

          Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
    'https://images.unsplash.com/photo-1554966428-fff3d7016132?q=80&w=832&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
  )),
                SizedBox(height: 5),
                Text("Your note", style: TextStyle(color: Colors.white)),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                CircleAvatar(radius: 25,
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1554966428-fff3d7016132?q=80&w=832&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),),
                SizedBox(height: 5),
                Text("User", style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}