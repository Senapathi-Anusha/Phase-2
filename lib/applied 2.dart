import 'package:flutter/material.dart';

void main() {
  runApp(const AppliedJobsApp());
}

class AppliedJobsApp extends StatelessWidget {
  const AppliedJobsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Applied Jobs',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const AppliedJobsPage(),
    );
  }
}

class AppliedJobsPage extends StatefulWidget {
  const AppliedJobsPage({super.key});

  @override
  State<AppliedJobsPage> createState() => _AppliedJobsPageState();
}

class _AppliedJobsPageState extends State<AppliedJobsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> appliedJobs = [
    {
      "title": "UI/UX Designer",
      "company": "Google",
      "status": "In Progress",
      "date": "25th June",
      "statusColor": Colors.blue,
      "logo":
      "https://upload.wikimedia.org/wikipedia/commons/2/2f/Google_2015_logo.svg"
    },
    {
      "title": "Frontend Developer",
      "company": "Microsoft",
      "status": "Sent",
      "date": "2nd Aug",
      "statusColor": Colors.orange,
      "logo":
      "https://upload.wikimedia.org/wikipedia/commons/9/96/Microsoft_logo_%282012%29.svg"
    },
    {
      "title": "Product Designer",
      "company": "Amazon",
      "status": "Failed",
      "date": "Save Today",
      "statusColor": Colors.red,
      "logo":
      "https://upload.wikimedia.org/wikipedia/commons/a/a9/Amazon_logo.svg"
    },
    {
      "title": "Clinical Research Associate",
      "company": "Apollo",
      "status": "Draft",
      "date": "Save Today",
      "statusColor": Colors.grey,
      "logo":
      "https://upload.wikimedia.org/wikipedia/commons/6/6f/Apollo_Hospitals_Logo.svg"
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
  }

  void _onEditResume(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit resume for $title')),
    );
  }

  void _onBookmark(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title bookmarked')),
    );
  }

  void _onNavItemTap(int index) {
    const items = ["Home", "Search", "Applications", "Add Job", "Profile"];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${items[index]} tapped")),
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
          Icon(Icons.notifications_none, color: Colors.black),
          SizedBox(width: 12),
          CircleAvatar(
            backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
            radius: 16,
          ),
          SizedBox(width: 12),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orange,
          tabs: const [
            Tab(text: 'Save'),
            Tab(text: 'Applied'),
            Tab(text: 'Interview'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          const Center(child: Text("No saved jobs yet")),
          _buildJobList(appliedJobs),
          _buildNoInterviewScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: _onNavItemTap,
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

  // Applied Jobs list
  Widget _buildJobList(List<Map<String, dynamic>> jobList) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: jobList.length,
      itemBuilder: (context, index) {
        final job = jobList[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8F3),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.network(
                    job['logo'],
                    height: 40,
                    width: 40,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.work, size: 40, color: Colors.grey),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(job['title'],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(job['company'],
                            style: const TextStyle(color: Colors.black54)),
                        Row(
                          children: [
                            const Text("Status : ",
                                style: TextStyle(color: Colors.black54)),
                            Text(
                              job['status'],
                              style: TextStyle(color: job['statusColor']),
                            ),
                          ],
                        ),
                        Text(
                          job['date'].startsWith("Applied")
                              ? job['date']
                              : "Applied on ${job['date']}",
                          style: const TextStyle(
                              color: Colors.black45, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _onBookmark(job['title']),
                    icon: const Icon(Icons.bookmark_border, color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _onEditResume(job['title']),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text("EDIT RESUME",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Interview tab
  Widget _buildNoInterviewScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.event_busy, size: 80, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            "No interviews yet",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            "Scheduled interviews appear here",
            style: TextStyle(color: Colors.black54, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
