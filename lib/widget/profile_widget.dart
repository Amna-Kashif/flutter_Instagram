import 'package:flutter/material.dart';

Widget profileStat(String number, String title) {
  return Column(
    children: [

      // NUMBER
      Text(
        number,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 5),

      // TITLE
      Text(
        title,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 14,
        ),
      ),
    ],
  );
}