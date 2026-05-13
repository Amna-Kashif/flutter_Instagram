import 'package:flutter/material.dart';
import 'package:instagram/widget/profile_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,

      child: Scaffold(
        backgroundColor: Colors.black,

        // APP BAR
        appBar: AppBar(
          backgroundColor: Colors.black,

          leading: const Icon(
            Icons.add,
            color: Colors.white,
            size: 28,
          ),

          // USERNAME
          centerTitle: true,
          title: const Text(
            'itx_amnakashif',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          actions: const [
            Icon(Icons.alternate_email, color: Colors.white),
            SizedBox(width: 15),
            Icon(Icons.menu, color: Colors.white, size: 28,),
            SizedBox(width: 10),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // TOP SECTION
                Row(
                  children: [

                    // PROFILE IMAGE
                    Stack(
                      children: [

                        const CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1554966428-fff3d7016132?q=80&w=832&auto=format&fit=crop',
                          ),
                        ),

                        // ADD ICON
                        Positioned(
                          bottom: 0,
                          right: 0,

                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: const Icon(
                              Icons.add,
                              color: Colors.black,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),

                      const SizedBox(width: 32),


Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    // NAME
    const Text(
      'Amna Kashif',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ),

    const SizedBox(height: 10),

    // STATS
    Row(
      children: [

        profileStat('0', 'posts'),
        const SizedBox(width: 27),

        profileStat('50', 'followers'),
        const SizedBox(width: 27),

        profileStat('40', 'following'),
      ],
    ),

    const SizedBox(height: 10),

  ],
),

                  ],   
                ),   

                const SizedBox(height: 10),
                  
    // BIO
    const Text(
      ' 94:6 \n Flutter Developer 💻',
      style: TextStyle(
        color: Colors.white70,
      ),
    ),
               
                const SizedBox(height: 10),


                // BUTTONS
                Row(
                  children: [

                    // EDIT PROFILE
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade900,
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        ),

                        onPressed: () {},

                        child: const Text(
                          'Edit Profile',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // SHARE PROFILE
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade900,
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        ),

                        onPressed: () {},

                        child: const Text(
                          'Share Profile',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // TABS
                const TabBar(
                  indicatorColor: Colors.white,

                  tabs: [

                    // POSTS
                    Tab(
                      icon: Icon(Icons.grid_on, color: Colors.white),
                    ),

                    // VIDEOS
                    Tab(
                      icon: Icon(Icons.video_collection_outlined,
                          color: Colors.white),
                    ),

                    // REPOSTS
                    Tab(
                      icon: Icon(Icons.repeat, color: Colors.white),
                    ),

                    // TAGGED
                    Tab(
                      icon: Icon(Icons.person_pin_outlined,
                          color: Colors.white),
                    ),
                  ],
                ),

                SizedBox(
                  height: 400,

                  child: TabBarView(
                    children: [

                      // POSTS TAB
                      const Center(
                        child: Text(
                          'No Posts Yet',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      // VIDEOS TAB
                      const Center(
                        child: Text(
                          'No Videos',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      // REPOST TAB
                      GridView.count(
                        crossAxisCount: 3,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 2,

                        children: [

                          Image.network(
                            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f',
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
                        ],
                      ),

                      // TAGGED TAB
                      const Center(
                        child: Text(
                          'No Tags Yet',
                          style: TextStyle(color: Colors.white),
                         ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}