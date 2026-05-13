import 'package:flutter/material.dart';

class ReelOverlayWidget extends StatelessWidget {
  const ReelOverlayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 10,
      right: 10,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // USER INFO
                Row(
                  children: [

                    const CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1554966428-fff3d7016132',
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      'itx_amnakashif',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 10),

                  OutlinedButton(
  style: OutlinedButton.styleFrom(
    side: const BorderSide(color: Colors.white),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6),
    ),

  padding: const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 5,
    ),

    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    minimumSize: const Size(0, 0),
  ),

  onPressed: () {},

  child: const Text(
    'Follow',
    style: TextStyle(color: Colors.white),
  ),
),
                  ],
                ),

                const SizedBox(height: 10),

                // CAPTION
                const Text(
                  'No Caption Needed 🔥',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 5),

                // MUSIC
                const Text(
                  'Original Audio',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // RIGHT SIDE ICONS
          Column(
            children: [

              // LIKE
              const Icon(
                Icons.favorite_border_outlined,
                color: Colors.white,
                size: 30,
              ),

              const SizedBox(height: 5),

              const Text(
                '120K',
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 20),

              // COMMENT
              const Icon(
                Icons.mode_comment_outlined,
                color: Colors.white,
                size: 28,
              ),

              const SizedBox(height: 5),

              const Text(
                '12K',
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 20),

              // REPOST
              const Icon(
                Icons.repeat,
                color: Colors.white,
                size: 30,
              ),

              const SizedBox(height: 5),

              const Text(
                '1K',
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 20),

              // SHARE
              const Icon(
                Icons.send,
                color: Colors.white,
                size: 28,
              ),

              const SizedBox(height: 5),

              const Text(
                '900',
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 20),

              // SAVE
              const Icon(
                Icons.bookmark_border,
                color: Colors.white,
                size: 30,
              ),

              const SizedBox(height: 20),

              // MORE
              const Icon(
                Icons.more_vert,
                color: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}