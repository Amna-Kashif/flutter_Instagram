import 'package:flutter/material.dart';
import 'package:instagram/widget/message_appbar.dart';
import 'package:instagram/widget/message_tile.dart';
import 'package:instagram/widget/note_widget.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Column(
          children: [

            // APP BAR
            const MessageAppBar(),

            const SizedBox(height: 10),

            // SEARCH BOX
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade900,
                  hintText: "Search or ask Meta AI",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.white),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(33),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // NOTES SECTION
            const NoteWidget(),

            const SizedBox(height: 10),

            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Messages",
                      style: TextStyle(color: Colors.white, fontSize: 18)),

                  Text("Requests",
                      style: TextStyle(color: Colors.blue, fontSize: 16)),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // CHAT LIST
            Expanded(
              child: ListView(
                children: const [
                  MessageTile(name: "User", subtitle: "Sent a reel"),
                  MessageTile(name: "User", subtitle: "Hi"),
                  MessageTile(name: "User", subtitle: "Sent a reel"),
                  MessageTile(name: "User", subtitle: "Hello"),
                  MessageTile(name: "User", subtitle: "4+ new messages"),
                  MessageTile(name: "User", subtitle: "3 new messages"),
                  MessageTile(name: "User", subtitle: "4 new messages"),
                  MessageTile(name: "User", subtitle: "4+ new messages"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}