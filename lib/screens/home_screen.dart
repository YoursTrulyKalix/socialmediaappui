import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Unique "Expensive" Usernames & Aesthetic Images
  final List<Map<String, String>> mockData = const [
    {"name": "kalixkj", "img": "https://i.pinimg.com/736x/05/5b/e5/055be5dc55a55aa87fdbf7df9b953463.jpg"},
    {"name": "SungJinWoo", "img": "https://i.pinimg.com/originals/a4/6a/a7/a46aa799d9cb7f21992dd209d44d02fb.jpg"},
    {"name": "Noir.Archive", "img": "https://images.unsplash.com/photo-1490481651871-ab68de25d43d?q=80&w=600"},
    {"name": "Velvet.Morning", "img": "https://images.unsplash.com/photo-1445205170230-053b83016050?q=80&w=600"},
    {"name": "Sartorial.Soul", "img": "https://images.unsplash.com/photo-1469334031218-e382a71b716b?q=80&w=600"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        title: const Text("SNAPVINE",
            style: TextStyle(fontSize: 22, letterSpacing: 4, fontWeight: FontWeight.w900, color: Colors.white)),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.blur_on, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: mockData.length,
                itemBuilder: (context, index) => _buildStory(index),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Divider(color: Colors.white10, height: 1)),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildThreadsPost(context, index % mockData.length),
              childCount: 15,
            ),
          ),
        ],
      ),
    );
  }

  void _showPinterestComments(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Color(0xFF0F0F0F),
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 15),
              width: 50, height: 5,
              decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Insights", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  Text(mockData[index]['name']!, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Divider(color: Colors.white10),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: 8,
                itemBuilder: (context, idx) => _buildCommentTile(idx),
              ),
            ),
            _buildCommentInput(),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentTile(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 18, backgroundImage: NetworkImage("https://i.pravatar.cc/150?u=$index")),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.4),
                    children: [
                      TextSpan(text: "curator_$index ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white70)),
                      const TextSpan(text: "The aesthetic depth here is unparalleled. Truly expensive vibes. ✨"),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text("12m  •  Reply", style: TextStyle(color: Colors.white24, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
      decoration: const BoxDecoration(color: Color(0xFF0F0F0F)),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white10)),
              child: const TextField(
                style: TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(hintText: "Write a comment...", hintStyle: TextStyle(color: Colors.white24), border: InputBorder.none),
              ),
            ),
          ),
          const SizedBox(width: 15),
          const CircleAvatar(backgroundColor: Colors.white, radius: 20, child: Icon(Icons.arrow_upward, color: Colors.black, size: 20)),
        ],
      ),
    );
  }

  Widget _buildThreadsPost(BuildContext context, int index) {
    bool isVideo = index % 3 == 0;
    String name = mockData[index]['name']!;
    String img = mockData[index]['img']!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 20, backgroundImage: NetworkImage(img)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Colors.white)),
                  const Text("Premium Collection", style: TextStyle(color: Colors.white38, fontSize: 11)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: isVideo
                ? const SnapvineVideoPlayer(url: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4')
                : Image.network(img, fit: BoxFit.cover),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(Icons.favorite_border, size: 26, color: Colors.white),
              const SizedBox(width: 25),
              GestureDetector(
                onTap: () => _showPinterestComments(context, index),
                child: const Icon(Icons.mode_comment_outlined, size: 24, color: Colors.white),
              ),
              const Spacer(),
              const Icon(Icons.bookmark_border, size: 26, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStory(int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          CircleAvatar(radius: 34, backgroundColor: Colors.white10, backgroundImage: NetworkImage(mockData[index]['img']!)),
          const SizedBox(height: 8),
          Text(mockData[index]['name']!.split('.')[0], style: const TextStyle(color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }
}

// --- FIXED VIDEO PLAYER (NO AUTO PLAY) ---
class SnapvineVideoPlayer extends StatefulWidget {
  final String url;
  const SnapvineVideoPlayer({super.key, required this.url});
  @override
  State<SnapvineVideoPlayer> createState() => _SnapvineVideoPlayerState();
}

class _SnapvineVideoPlayerState extends State<SnapvineVideoPlayer> {
  late VideoPlayerController _controller;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized
        ? GestureDetector(
      onTap: () {
        setState(() {
          _controller.value.isPlaying ? _controller.pause() : _controller.play();
          _hasStarted = true;
        });
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
          if (!_controller.value.isPlaying)
            CircleAvatar(
              backgroundColor: Colors.black26,
              radius: 30,
              child: Icon(
                _hasStarted ? Icons.play_arrow : Icons.play_circle_outline,
                color: Colors.white,
                size: 40,
              ),
            ),
        ],
      ),
    )
        : const SizedBox(height: 200, child: Center(child: CircularProgressIndicator(color: Colors.white10)));
  }
}