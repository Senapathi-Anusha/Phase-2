import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ChatsScreen(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
    );
  }
}

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({Key? key}) : super(key: key);

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  bool showFilterMenu = false;

  final chats = [
    {'name': 'Haley James', 'msg': 'Lorem ipsum is not simply random text.', 'count': 9},
    {'name': 'Nathan Scott', 'msg': 'Lorem ipsum is not simply random text.', 'count': 0},
    {'name': 'Brooke Davis', 'msg': 'Lorem ipsum is not simply random text.', 'count': 0},
    {'name': 'Jamine Scott', 'msg': 'Lorem ipsum is not simply random text.', 'count': 2},
    {'name': 'Marvin McFadden', 'msg': 'Lorem ipsum is not simply random text.', 'count': 0},
    {'name': 'Jake Jagielski', 'msg': 'Lorem ipsum is not simply random text.', 'count': 0},
    {'name': 'Peyton Sawyer', 'msg': 'Lorem ipsum is not simply random text.', 'count': 0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8F0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text('Chats', style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.black), onPressed: () {}),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CircleAvatar(backgroundImage:AssetImage("assets/images/Ellipse 1.jpg")),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => setState(() => showFilterMenu = !showFilterMenu),
                      icon: const Text('Filter', style: TextStyle(color: Colors.black, fontSize: 16)),
                      label: const Icon(Icons.tune, color: Colors.black),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: const Color(0xFFFFF4E6), borderRadius: BorderRadius.circular(20)),
                  child: ListView.builder(
                    itemCount: chats.length,
                    itemBuilder: (context, i) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage("assets/images/Ellipse.jpg"),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(chats[i]['name'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(chats[i]['msg'] as String, style: TextStyle(fontSize: 13, color: Colors.grey[600]), maxLines: 1, overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                          if ((chats[i]['count'] as int) > 0)
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(color: Color(0xFFFF5722), shape: BoxShape.circle),
                              child: Text('${chats[i]['count']}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (showFilterMenu)
            Positioned(
              top: 60,
              right: 16,
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 160,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.orange, width: 2)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildMenuItem('Previous', () {
                        setState(() => showFilterMenu = false);
                        print('Previous selected');
                      }),
                      Divider(height: 1, color: Colors.grey[300]),
                      _buildMenuItem('Latest', () {
                        setState(() => showFilterMenu = false);
                        print('Latest selected');
                      }),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(color: const Color(0xFFFFF8F0), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(icon:Image.asset("assets/images/Menu 1.png",height:75), onPressed: () {}),
            IconButton(icon:Image.asset("assets/images/Menu 11.png",height:75), onPressed: () {}),
            IconButton(icon: Image.asset("assets/images/Menu 15.png", height: 75), onPressed: () {}),
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(color: Color(0xFFFF5722), shape: BoxShape.circle),
              child: IconButton(icon: Image.asset("assets/images/Menu 14.png", height: 75), onPressed: () {}),
            ),
            IconButton(icon: Image.asset("assets/images/Menu 5.png", height: 75), onPressed: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
      ),
    );
  }
}