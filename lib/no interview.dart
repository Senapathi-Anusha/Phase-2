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
      home: const JobTabsScreen(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),// 🔥 Main Tab Screen
    );
  }
}

// ======================================================
// 🔹 MAIN SCREEN WITH TAB BAR
// ======================================================
class JobTabsScreen extends StatelessWidget {
  const JobTabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // SAVE | APPLIED | INTERVIEW
      initialIndex: 2, // Start with "Interview" tab
      child: Scaffold(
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
            "Applied Jobs",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),

          actions: const [
            Icon(Icons.notifications, color: Colors.black, size: 26),
            SizedBox(width: 16),
            CircleAvatar(
              radius: 15,
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
            SizedBox(width: 16),
          ],

          bottom: TabBar(
            indicatorColor: Colors.deepOrange,
            indicatorWeight: 3,
            labelColor: Colors.deepOrange,
            unselectedLabelColor: Color(0xFF545454),
            tabs: const [
              Tab(text: "Save"),
              Tab(text: "Applied"),
              Tab(text: "Interview"),
            ],
          ),
        ),

        // ======================================================
        // 🔹 TAB CONTENT (3 SCREENS)
        // ======================================================
        body: const TabBarView(
          children: [
            SaveTab(),
            AppliedTab(),
            InterviewTab(), // Your existing UI moved here
          ],
        ),

        // ======================================================
        // 🔹 BOTTOM NAVIGATION
        // ======================================================
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 1,
          onTap: (index) {},
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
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
              icon: Image.asset("assets/images/Menu 7.png", height: 72),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 9.png", height: 72),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 5.png", height: 72),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// 🔹 TAB 1 — SAVE
// ======================================================
class SaveTab extends StatelessWidget {
  const SaveTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Saved Jobs",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}

// ======================================================
// 🔹 TAB 2 — APPLIED
// ======================================================
class AppliedTab extends StatelessWidget {
  const AppliedTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Applied Jobs",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}

// ======================================================
// 🔹 TAB 3 — INTERVIEW (Your Existing Screen)
// ======================================================
class InterviewTab extends StatelessWidget {
  const InterviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),

        // ---------- IMAGE ----------
        Center(
          child: Image.asset(
            "assets/images/no interview.png",
            width: 200,
          ),
        ),

        const SizedBox(height: 40),

        // ---------- MAIN TEXTS ----------
        const Text(
          "No interviews yet",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "Scheduled interviews appear here",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xFF000000),
          ),
        ),
      ],
    );
  }
}
