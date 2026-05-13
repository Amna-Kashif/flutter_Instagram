import 'dart:async';
import 'package:flutter/material.dart';
import 'package:instagram/widget/bottom_nav.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const InstaBottomNav(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          const SizedBox(),

          Center(
            child: Image.network(
              'https://cdn-icons-png.flaticon.com/512/2111/2111463.png',
              height: 80,
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(bottom: 30),
            child: Column(
              children: [
                Text(
                  'from',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Meta',
                  style: TextStyle(
                    color: Color.fromARGB(255, 166, 2, 70),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}