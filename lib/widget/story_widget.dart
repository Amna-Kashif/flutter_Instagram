import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {

  final String image;
  final String name;
  final bool isMyStory;

  const StoryWidget({
    super.key,
    required this.image,
    required this.name,
    this.isMyStory = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),

      child: Column(
        children: [

          Stack(
            children: [

              // Story Circle
              Container(
                padding: const EdgeInsets.all(3),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color.fromARGB(255, 195, 27, 83),
                    width: 2,
                  ),
                ),

                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(image),
                ),
              ),

              // ADD ICON
              if (isMyStory)
                const Positioned(
                  bottom: 0,
                  right: 0,

                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.white,

                    child: Icon(
                      Icons.add,
                      color: Colors.black,
                      size: 15,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}