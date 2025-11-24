import 'package:flutter/material.dart';
import 'package:myappnew/Save.dart';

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
        fontFamily: 'DMSans',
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
      "fontFamily": 'dm Sans',
      "logo":"assets/images/Google.png",
    },
    {
      "title": "Frontend Developer",
      "company": "Microsoft",
      "status": "Sent",
      "date": "2nd Aug",
      "statusColor": Colors.orange,
      "logo":"assets/images/Microsoft.png",
    },
    {
      "title": "Product Designer",
      "company": "Amazon",
      "status": "Failed",
      "date": "Save Today",
      "statusColor": Colors.red,
      "logo":"assets/images/Google.png",
    },
    {
      "title": "Clinical Research Associate",
      "company": "Apollo",
      "status": "Draft",
      "date": "Save Today",
      "statusColor": Colors.grey,
      "logo":"assets/images/Google.png",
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
        title: const Text("Applied Jobs",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 12),
          CircleAvatar(
            backgroundImage: NetworkImage("assets/images/profile.jpg"),
            radius: 16,
          ),
          SizedBox(width: 12),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.deepOrange,
          onTap: (index) {
            if (index == 0){
              _tabController.animateTo(1);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SavedJobsApp()),
              );
              }
            },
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
          const Center(child: Text("No interviews scheduled")),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.deepOrange,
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

                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _onEditResume(job['title']),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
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
}
