import 'package:flutter/material.dart';

class SearchGridWidget extends StatelessWidget {
  const SearchGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(

      // 4 columns
      crossAxisCount: 3,
      // aspect ratio of each item
      childAspectRatio: 0.6,
      // spacing
      crossAxisSpacing: 2,
      mainAxisSpacing: 2,

      children: [

        Image.network(
          'https://images.unsplash.com/photo-1777303799010-d062e096c5ff?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1496747611176-843222e1e57c',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1517841905240-472988babdf9',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1554966428-fff3d7016132?q=80&w=832&auto=format&fit=crop',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1777303799010-d062e096c5ff?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1496747611176-843222e1e57c',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1496747611176-843222e1e57c',
          fit: BoxFit.cover,
        ),

        Image.network(
          'https://images.unsplash.com/photo-1777303799010-d062e096c5ff?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}