import 'package:flutter/material.dart';
import 'package:instagram/widget/reel_item_widget.dart';

class ReelScreen extends StatelessWidget {
  const ReelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: PageView(
        scrollDirection: Axis.vertical,

        children: const [

          ReelItemWidget(
            mediaUrl:
                'https://images.unsplash.com/photo-1777303799010-d062e096c5ff?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          ),

          ReelItemWidget(
            mediaUrl:
                'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f',
          ),

          ReelItemWidget(
            mediaUrl:
                'https://images.unsplash.com/photo-1778512828600-4a6540a1a115?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          ),
        ],
      ),
    );
  }
}