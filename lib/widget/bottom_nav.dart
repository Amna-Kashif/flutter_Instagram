import 'package:flutter/material.dart';
import 'package:instagram/screens/home_screen.dart';
import 'package:instagram/screens/message_screen.dart';
import 'package:instagram/screens/profile_screen.dart';
import 'package:instagram/screens/reel_screen.dart';
import 'package:instagram/screens/search_screen.dart';

class InstaBottomNav extends StatefulWidget {
  const InstaBottomNav({super.key});

  @override
  State<InstaBottomNav> createState() => _InstaBottomNavState();
}

class _InstaBottomNavState extends State<InstaBottomNav> {

  // Current selected tab
  int selectedIndex = 0;

  // Dummy Screens
  final List<Widget> screens = [
    const HomeScreen(),
    const ReelScreen(),
    const MessageScreen(),
    const SearchScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Current Screen
      backgroundColor: Colors.black,
      body: screens[selectedIndex],

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(

        // Current selected item
        currentIndex: selectedIndex,

        // Jab user click kare
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        // Insta style
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,

        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,

        showSelectedLabels: false,
        showUnselectedLabels: false,

        items: const [

          // Home
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '',
          ),

          // Reels
          BottomNavigationBarItem(
            icon: Icon(Icons.video_collection_outlined),
            label: '',
          ),

          // Add Post
          BottomNavigationBarItem(
            icon: Icon(Icons.send),
            label: '',
          ),

          // Search
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: '',
          ),

          // Profile
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 12,
              backgroundImage: NetworkImage(
                'https://images.unsplash.com/photo-1554966428-fff3d7016132?q=80&w=832&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}