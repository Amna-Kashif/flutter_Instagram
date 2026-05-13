import 'package:flutter/material.dart';
import 'package:instagram/widget/search_grid_widget.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            children: [

              // TOP SEARCH BAR
              Row(
                children: [

                  // SEARCH FIELD
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),

                      decoration: BoxDecoration(
                        color: Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const TextField(
                        style: TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Search with Meta AI',
                          hintStyle: TextStyle(color: Colors.grey),

                          icon: Icon(
                            Icons.search,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // RIGHT ICON
                  const Icon(
                    Icons.photo_filter_sharp,
                    color: Colors.white,
                    size: 28,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // GRID SECTION
              const Expanded(
                child: SearchGridWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}