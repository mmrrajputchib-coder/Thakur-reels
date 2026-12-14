
import 'package:flutter/material.dart';

void main() {
  runApp(const ThakurReelsApp());
}

class ThakurReelsApp extends StatelessWidget {
  const ThakurReelsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thakur Reels',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  final PageController pageController = PageController();

  final List<String> tabs = [
    'Home',
    'Explore',
    'Upload',
    'Likes',
    'Profile',
  ];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void showUpload() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(18),
              child: Text(
                'Upload Video',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 22,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.video_library,
                color: Colors.amber,
              ),
              title: const Text('Select Video'),
              onTap: () {
                Navigator.pop(context);
                showMessage('Video gallery will be connected later.');
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.videocam,
                color: Colors.amber,
              ),
              title: const Text('Record Video'),
              onTap: () {
                Navigator.pop(context);
                showMessage('Camera will be connected later.');
              },
            ),
          ],
        ),
      ),
    );
  }

  void showChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Thakur Reels Chat',
          style: TextStyle(color: Colors.amber),
        ),
        content: const Text(
          'Secure chat will be connected later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget buildReel(int index) {
    return Container(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF29200A),
                  Colors.black,
                  Color(0xFF171717),
                ],
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.play_circle_fill,
                  color: Colors.amber,
                  size: 85,
                ),
                const SizedBox(height: 15),
                Text(
                  'REEL ${index + 1}',
                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Video player coming soon',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            right: 85,
            bottom: 25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '@thakur_reels',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'Welcome to Thakur Reels #${index + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Positioned(
            right: 15,
            bottom: 30,
            child: Column(
              children: [
                IconButton(
                  onPressed: () => showMessage('Like feature coming soon'),
                  icon: const Icon(
                    Icons.favorite,
                    color: Colors.amber,
                    size: 32,
                  ),
                ),
                const Text('Like'),
                const SizedBox(height: 15),
                IconButton(
                  onPressed: showChat,
                  icon: const Icon(
                    Icons.comment,
                    color: Colors.amber,
                    size: 30,
                  ),
                ),
                const Text('Chat'),
                const SizedBox(height: 15),
                IconButton(
                  onPressed: () => showMessage('Share feature coming soon'),
                  icon: const Icon(
                    Icons.share,
                    color: Colors.amber,
                    size: 30,
                  ),
                ),
                const Text('Share'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'THAKUR REELS',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: showChat,
            icon: const Icon(
              Icons.chat,
              color: Colors.amber,
            ),
          ),
        ],
      ),
      body: selectedIndex == 0
          ? PageView.builder(
              controller: pageController,
              scrollDirection: Axis.vertical,
              itemCount: 10,
              itemBuilder: (context, index) => buildReel(index),
            )
          : Center(
              child: Text(
                tabs[selectedIndex],
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 28,
                ),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: (index) {
          if (index == 2) {
            showUpload();
            return;
          }
          setState(() => selectedIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Upload',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Likes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
