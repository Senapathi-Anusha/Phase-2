import 'package:flutter/material.dart';

void main() {
  runApp(const InterviewApp());
}

class InterviewApp extends StatelessWidget {
  const InterviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Interview Schedule',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'DM Sans',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
      ),
      home: const InterviewSchedulePage(),
    );
  }
}

class InterviewSchedulePage extends StatelessWidget {
  const InterviewSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const CustomBottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.arrow_back_ios_new, size: 20),
                  Row(
                    children: [
                      const Icon(Icons.notifications_none_outlined, size: 26),
                      const SizedBox(width: 16),
                      CircleAvatar(
                        radius: 20,
                        backgroundImage:
                        AssetImage("assets/images/Ellipse 1.jpg"),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),
              const Text(
                "Interview Schedule",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),

              // Morning section
              buildSectionTitle("Morning", "12, June"),
              buildInterviewCard(
                name: "Daniel Reynolds",
                role: "UI/UX designer",
                status: "Upcoming",
                statusColor: Colors.deepOrangeAccent,
                callType: "Screening call",
                time: "10:30AM - 11:30AM",
                avatar: "assets/images/Claudia.jpg",
              ),

              buildSectionTitle("Morning", "10, June"),
              buildInterviewCard(
                name: "Ahmed Rahman",
                role: "Product designer",
                status: "Completed",
                statusColor: Colors.grey.shade300,
                callType: "Review",
                time: "9:00AM - 10:00AM",
                avatar: "assets/images/Ellipse 2.jpg",
                statusTextColor: Colors.black87,
              ),

              buildSectionTitle("Afternoon", "14, June"),
              buildInterviewCard(
                name: "Olivia Mitchell",
                role: "Software Engineer",
                status: "Upcoming",
                statusColor: Colors.deepOrangeAccent,
                callType: "Screening call",
                time: "2:30AM - 3:30AM",
                avatar: "assets/images/Claudia.jpg",
              ),

              buildSectionTitle("Evening", ""),
              buildInterviewCard(
                name: "Daniel Reynolds",
                role: "Full Stack Developer",
                status: "Join Call",
                statusColor: Colors.tealAccent.shade100,
                callType: "Interview Round",
                time: "5:45AM - 6:45AM",
                avatar: "assets/images/Claudia.jpg",
                statusTextColor: Colors.teal.shade700,
              ),

              buildSectionTitle("Evening", "24, July"),
              buildInterviewCard(
                name: "Daniel Reynolds",
                role: "QA / Test Engineer",
                status: "Upcoming",
                statusColor: Colors.deepOrangeAccent,
                callType: "Screening call",
                time: "5:00AM - 6:00AM",
                avatar: "assets/images/Claudia.jpg",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title, String date) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            date,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInterviewCard({
    required String name,
    required String role,
    required String status,
    required Color statusColor,
    required String callType,
    required String time,
    required String avatar,
    Color statusTextColor = Colors.white,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(avatar),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      role,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusTextColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            callType,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
            child: Text(
              time,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Example actions
    switch (index) {
      case 0:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Home Clicked")),
        );
        break;
      case 1:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Chat Clicked")),
        );
        break;
      case 2:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Add Clicked")),
        );
        break;
      case 3:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Grid Clicked")),
        );
        break;
      case 4:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile Clicked")),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex,
      onTap: _onItemTapped,
      selectedItemColor: Colors.deepOrangeAccent,
      unselectedItemColor: Colors.black54,
      showSelectedLabels: false,
      showUnselectedLabels: false,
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
    );
  }
}