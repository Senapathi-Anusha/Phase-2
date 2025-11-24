import 'package:flutter/material.dart';
import 'package:myappnew/applied%201.dart';

void main() {
  runApp(const SavedJobsApp());
}

class SavedJobsApp extends StatelessWidget {
  const SavedJobsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saved Jobs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'DMSans',
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SavedJobsPage(),
    );
  }
}

class SavedJobsPage extends StatefulWidget {
  const SavedJobsPage({super.key});

  @override
  State<SavedJobsPage> createState() => _SavedJobsPageState();
}

class _SavedJobsPageState extends State<SavedJobsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _savedJobs = [
    {
      "title": "UI/UX Designer",
      "company": "Google",
      "location": "Remote",
      "date": "Save Today",
      "logo": "assets/images/Google.png",
    },
    {
      "title": "Frontend Developer",
      "company": "Microsoft",
      "location": "Remote",
      "date": "Save Today",
      "logo": "assets/images/Microsoft.png",
    },
    {
      "title": "Product Designer",
      "company": "Amazon",
      "location": "Remote",
      "date": "Save Today",
      "logo": "assets/images/Google.png",
    },
    {
      "title": "Clinical Research Associate",
      "company": "Apollo",
      "location": "Remote",
      "date": "Save Today",
      "logo": "assets/images/Google.png",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _onApplyNow(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Applied for $title successfully!")),
    );
  }

  void _onBookmarkTap(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$title removed from saved jobs")),
    );
  }

  void _onNavItemTap(int index) {
    const pages = ["Home", "Search", "Applied Jobs", "Add Job", "Profile"];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${pages[index]} tapped")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Applied Jobs",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundImage: NetworkImage("assets/images/profile.jpg"),
            radius: 16,
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // Tab Bar
          TabBar(
            controller: _tabController,
            labelColor: Colors.orange,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.deepOrange,
            indicatorWeight: 2.5,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            onTap: (index) {
              if (index == 0){
                _tabController.animateTo(1);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AppliedJobsApp()),
                );
              }
            },
            tabs: const [
              Tab(text: "Save"),
              Tab(text: "Applied"),
              Tab(text: "Interview"),
            ],
          ),
          const SizedBox(height: 10),

          // Tab Bar View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Saved Jobs
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _savedJobs.length,
                  itemBuilder: (context, index) {
                    final job = _savedJobs[index];
                    return _buildJobCard(job);
                  },
                ),

                // Applied Jobs (placeholder)
                const Center(
                    child: Text("No applied jobs yet",
                        style: TextStyle(color: Colors.grey))),

                // Interview (placeholder)
                const Center(
                    child: Text("No interviews yet",
                        style: TextStyle(color: Colors.grey))),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.deepOrange,
        currentIndex: 2,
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
    );
  }

  // Job Card UI
  Widget _buildJobCard(Map<String, dynamic> job) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F3),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Company Logo
              Image.asset(job["logo"], width: 35, height: 35),

              const SizedBox(width: 10),

              // Job Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(job["title"],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(job["company"],
                        style: const TextStyle(
                            color: Colors.black87, fontSize: 13)),
                    Text(job["location"],
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                    Text(job["date"],
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),

              // Bookmark Icon
              IconButton(
                icon: const Icon(Icons.bookmark, color: Colors.black),
                onPressed: () => _onBookmarkTap(job["title"]),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Apply Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _onApplyNow(job["title"]),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                "APPLY NOW",
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}





