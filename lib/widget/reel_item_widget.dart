import 'package:flutter/material.dart';
import 'package:instagram/widget/reel_overlay_widget.dart';

class ReelItemWidget extends StatelessWidget {
  final String mediaUrl;

  const ReelItemWidget({
    super.key,
    required this.mediaUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        // BACKGROUND REEL
        SizedBox(
          height: double.infinity,
          width: double.infinity,

          child: Image.network(
            mediaUrl,
            fit: BoxFit.cover,
          ),
        ),

        //  LITTLE DARK OVERLAY
        Container(
          color: Colors.black.withOpacity(0.2),
        ),

        // APP BAR
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),

            child: Row(
              children: const [
                Icon(Icons.add, color: Colors.white, size: 31,),

                Spacer(),

                Text(
                  'Reels',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Icon(Icons.keyboard_arrow_down, color: Colors.white),

                Spacer(),

                Icon(Icons.align_horizontal_center_outlined, color: Colors.white),
              ],
            ),
          ),
        ),

        const ReelOverlayWidget(),
      ],
    );
  }
}