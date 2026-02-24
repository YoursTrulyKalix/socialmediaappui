import 'package:flutter/material.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const Icon(Icons.close),
        title: const Text("Create New Post"),
        actions: [
          TextButton(onPressed: () {}, child: const Text("Share", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 16)))
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            color: Colors.grey[900],
            child: const Icon(Icons.add_a_photo_outlined, color: Colors.white54, size: 50),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              maxLines: 4,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "What's on your mind? #aesthetic #vibes",
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
          const Divider(color: Colors.white10),
          ListTile(
            leading: const Icon(Icons.location_on_outlined, color: Colors.white),
            title: const Text("Add Location", style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          ),
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_outlined, color: Colors.white),
            title: const Text("Tag People", style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}