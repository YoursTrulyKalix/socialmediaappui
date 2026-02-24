import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
            "Messages", style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.edit_note), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // 1. AUREVIAN AI TOP LAYER
          _buildAurevianEntry(context),

          const Divider(color: Colors.white10, height: 1),

          // 2. NOTES TRAY (Fixed height wrapper)
          // Wrapping in a Container/SizedBox with height is required for horizontal lists
          Container(
            height: 140, // Specific height ensures notes are visible
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 8,
              itemBuilder: (context, index) => _buildNoteItem(index),
            ),
          ),

          const Divider(color: Colors.white10, height: 1),

          // 3. REGULAR MESSAGES
          Expanded(
            child: ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) =>
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[900],
                      child: const Icon(Icons.person, color: Colors.white24),
                    ),
                    title: Text("User $index",
                        style: const TextStyle(color: Colors.white)),
                    subtitle: const Text(
                        "Sent 1h ago", style: TextStyle(color: Colors.grey)),
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAurevianEntry(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blueAccent.withOpacity(0.2),
            Colors.purpleAccent.withOpacity(0.1)
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.auto_awesome, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ask Aurevian",
                    style: TextStyle(color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                Text("In-app assistant • Online",
                    style: TextStyle(color: Colors.blueAccent, fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.blueAccent.withOpacity(0.5)),
        ],
      ),
    );
  }

  _buildNoteItem(int index) {
    final List<String> fakeNotes = [
      "Working today 👨‍💻",
      "Busy rn",
      "Available later",
      "Coffee first ☕",
      "Coding mode",
      "Hello world!",
      "Gaming later 🎮",
      "Offline soon"
    ];

    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: SizedBox(
        width: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            /// FIXED NOTE AREA (keeps alignment equal)
            SizedBox(
              height: 34,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Text(
                    fakeNotes[index % fakeNotes.length],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 6),

            /// AVATAR
            const CircleAvatar(
              radius: 26,
              backgroundColor: Colors.black,
              child: Icon(
                Icons.person,
                color: Colors.white24,
              ),
            ),

            const SizedBox(height: 6),

            /// USERNAME
            Text(
              "User $index",
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}