import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ChatsScreen(),
    );
  }
}

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ============================ APP BAR ============================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black, size: 28),
          SizedBox(width: 16),
          CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage("assets/images/user1.png"),
          ),
          SizedBox(width: 16),
        ],
      ),

      // ============================ BODY ============================
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Chats",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Filter Button
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.black26),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      "Filter",
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.filter_list, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // ============================ CHAT LIST ============================
            Expanded(
              child: ListView(
                children: [
                  chatTile("Haley James", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 9),
                  chatTile("Nathan Scott", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 0),
                  chatTile("Brooke Davis", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 0),
                  chatTile("Jamine Scott", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 2),
                  chatTile("Marvin McFadden", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 0),
                  chatTile("Jake Jagielski", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 0),
                  chatTile("Peyton Sawyer", "assets/images/user1.png", "Lorem Ipsum is not simply random text.", 0),
                ],
              ),
            )
          ],
        ),
      ),

      // ============================ BOTTOM NAV ============================
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.deepOrange,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 11.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 15.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 14.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 5.png", height: 72),
            label: '',
          ),
        ],
      ),
    );
  }
}

  // ============================ CHAT TILE ============================
  Widget chatTile(String name, String imageUrl, String message, int unread) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5EF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundImage: AssetImage("assets/images/Ellipse.jpg"),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 3),
                Text(
                  message,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),
          ),

          // Unread Badge
          if (unread > 0)
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(
                unread.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  // ============================ NAV ICON ============================
  Widget navIcon(String asset, {bool isCenter = false}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: isCenter
          ? BoxDecoration(
        color: Colors.orange,
        shape: BoxShape.circle,
      )
          : null,
      child: Image.asset(
        asset,
        height: isCenter ? 28 : 26,
        color: isCenter ? Colors.white : Colors.orange,
      ),
    );
  }

