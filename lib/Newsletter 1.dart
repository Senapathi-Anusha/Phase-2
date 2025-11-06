import 'package:flutter/material.dart';

void main() {
  runApp(const NewsletterDetailApp());
}

class NewsletterDetailApp extends StatelessWidget {
  const NewsletterDetailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Newsletter Detail',
      debugShowCheckedModeBanner: false,
      home: const NewsletterDetailPage(),
    );
  }
}

class NewsletterDetailPage extends StatelessWidget {
  const NewsletterDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Newsletter",
          style: TextStyle(color: Colors.black, fontFamily:'dm Sans.ttf',fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notification Clicked')),
              );
            },
          ),
          const CircleAvatar(
            backgroundImage: NetworkImage("assets/images/profile.jpg"),
            radius: 16,
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.all(10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.orange),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.orange),
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Newsletter Preview",
              style: TextStyle(fontFamily:'dm Sans.ttf',fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

            // Newsletter Image Card
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  Image.network(
                    'https://images.pexels.com/photos/1181355/pexels-photo-1181355.jpeg',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Text(
                      "Top 5 Resume Mistakes That Are Costing You Job Interviews",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: 'dmSans.ttf',
                        fontWeight: FontWeight.bold,
                        shadows: [Shadow(blurRadius: 3, color: Colors.black)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Nisha Kapoor • 2 hours ago",
                  style: TextStyle(color: Colors.grey, fontFamily:'dm Sans.ttf',fontSize: 12),
                ),
                Row(
                  children: [
                    Icon(Icons.visibility_outlined, size: 14,
                        color: Colors.grey),
                    SizedBox(width: 4),
                    Text("204",
                        style: TextStyle(color: Colors.grey, fontFamily:'dm Sans.ttf',fontSize: 12)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Content Section
            const Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily:'dm Sans.ttf',
                  fontSize: 15,
                  height: 1.4,
                  color: Colors.black),
            ),
            const SizedBox(height: 10),
            const Text(
              "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.",
              style: TextStyle(color: Colors.black87, fontFamily:'dm Sans.ttf',height: 1.5),
            ),
            const SizedBox(height: 10),
            const Text(
              "The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, "
                  "as opposed to using 'Content here, content here', making it look like readable English. "
                  "Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, "
                  "and a search for 'lorem ipsum' will uncover many web sites still in their infancy.",
              style: TextStyle(color: Colors.black87,fontFamily:'dm Sans.ttf', height: 1.5),
            ),
            const SizedBox(height: 10),
            const Text(
              "Various versions have evolved over the years, sometimes by accident, "
                  "sometimes on purpose (injected humour and the like).",
              style: TextStyle(color: Colors.black87, fontFamily:'dm Sans.ttf',height: 1.5),
            ),
            const SizedBox(height: 30),

            // Subscribe Button
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'You have subscribed to the newsletter!')),
                  );
                },
                child: const Text(
                  "SUBSCRIBE TO NEWSLETTER",
                  style: TextStyle(
                      color: Colors.white, fontFamily:'dm Sans.ttf',fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
        // newsletter active
        onTap: (index) {
          switch (index) {
            case 0:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Home Clicked')));
              break;
            case 1:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Jobs Clicked')));
              break;
            case 2:
              ScaffoldMessenger.of(context)
                  .showSnackBar(
                  const SnackBar(content: Text('Newsletter Clicked')));
              break;
            case 3:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Add Clicked')));
              break;
            case 4:
              ScaffoldMessenger.of(context)
                  .showSnackBar(
                  const SnackBar(content: Text('Profile Clicked')));
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 2.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 3.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 4.png", height: 72),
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
