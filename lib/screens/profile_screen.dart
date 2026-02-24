import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            // Profile Header Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.grey[900],
                        // Default Profile Icon (No Image)
                        child: const Icon(Icons.person, size: 50, color: Colors.white24),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text("Edit profile", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text("Creative Soul",
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text("@creative_soul", style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 12),
                  const Text("Digital Artist | Exploring the world through Flutter #Dart #UIUX",
                      style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Text("2.4k", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(" Following", style: TextStyle(color: Colors.grey)),
                      SizedBox(width: 20),
                      Text("180", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(" Followers", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            // Sticky Tabs
            const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: [
                Tab(text: "Posts"),
                Tab(text: "Replies"),
                Tab(text: "Media"),
              ],
            ),
            // Content
            Expanded(
              child: TabBarView(
                children: [
                  _buildPostGrid(),
                  const Center(child: Text("No replies yet")),
                  const Center(child: Text("No media yet")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(1),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 1, mainAxisSpacing: 1),
      itemCount: 12,
      itemBuilder: (context, index) => Container(
        color: Colors.grey[900],
        child: Image.network('https://picsum.photos/200?sig=$index', fit: BoxFit.cover),
      ),
    );
  }
}