import 'package:flutter/material.dart';
import 'package:myappnew/Explore.dart';
import 'package:myappnew/Newsletter%201.dart';
import 'package:myappnew/Payment%20modul.dart';
import 'package:myappnew/Profile%20setting.dart';
import 'package:myappnew/Recject.dart';
import 'package:myappnew/Save.dart';
import 'package:myappnew/apply.dart';
void main() {
  runApp(const NewsletterApp());
}

class NewsletterApp extends StatelessWidget {
  const NewsletterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Newsletter Page',
      theme: ThemeData(
        fontFamily: 'DMSans',
        primarySwatch: Colors.deepOrange,
      ),
      debugShowCheckedModeBanner: false,
      home: const NewsletterPage(),
    );
  }
}

class NewsletterPage extends StatelessWidget {
  const NewsletterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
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
            backgroundImage: NetworkImage(
            "assets/images/profile.jpg"), // user avatar placeholder
            radius: 16,
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Color(0xFFFFF3E0),
                contentPadding: const EdgeInsets.all(10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFFFF3E0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xFFFFF3E0)),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Newsletter Preview
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NewsletterDetailPage()),
                );
              },
              child: const Text(
                "Newsletter Preview",
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  newsletterCard(
                    image:
                    'https://images.pexels.com/photos/1181355/pexels-photo-1181355.jpeg',
                    title:
                    'Top 5 Resume Mistakes That Are Costing You Job Interviews',
                    author: 'Nisha Kapoor',
                    views: 204,
                    time: '2 hours ago',
                  ),
                  newsletterCard(
                    image:
                    'https://images.pexels.com/photos/3183172/pexels-photo-3183172.jpeg',
                    title: 'UI/UX Design Trends 2025',
                    author: 'Arjun Patel',
                    views: 321,
                    time: '6 hours ago',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Exclusive Job",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "See All",
                  style: TextStyle(color: Colors.orange),
                ),
              ],
            ),
            const SizedBox(height: 10),

            exclusiveJobItem(
              image:
              "assets/images/Rectangle 1.png",
              title: '3 Ways to Crack Your First Technical Interview',
              date: 'Aug 6, 2025',
            ),
            exclusiveJobItem(
              image:
              "assets/images/Rectangle 2.png",
              title: 'Work from Anywhere – Companies Hiring Globally',
              date: 'Aug 15, 2025',
            ),
            exclusiveJobItem(
              image:
              "assets/images/Rectangle 3.png",
              title: 'Salary Trends 2025: What to Expect Across Roles',
              date: 'Aug 20, 2025',
            ),
          ],
        ),
      ),

        // Bottom Navigation Bar
    bottomNavigationBar: BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    currentIndex: 2, // Newsletter tab active
    onTap: (index) {
      switch (index) {
        case 0:
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Home Clicked')));
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => JobCardPage()));
          break;
        case 1:
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Jobs Clicked')));
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => JobFinderApp()));
          break;
        case 2:
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Newsletter Clicked')));
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => PaymentPage()));
          break;
        case 3:
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add Clicked')));
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => SavedJobsPage()));
          break;
        case 4:
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile Clicked')));
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => ProfileSettingPage()));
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

  Widget newsletterCard({
    required String image,
    required String title,
    required String author,
    required int views,
    required String time,
  }) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                Image.network(image, height: 140, width: 260, fit: BoxFit.cover),
                Positioned(
                  bottom: 8,
                  left: 8,
                  right: 8,
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      shadows: [Shadow(blurRadius: 3, color: Colors.black)],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(author,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Row(
                children: [
                  const Icon(Icons.visibility_outlined,
                      size: 14, color: Colors.grey),
                  Text(' $views', style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget exclusiveJobItem({
    required String image,
    required String title,
    required String date,
  }) {
    return GestureDetector(
      onTap: () {
        // handle tap on job item
        debugPrint("Clicked on $title");
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(image, height: 60, width: 60, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}








