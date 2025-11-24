import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: DashboardPage(),
  ));
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Example actions for navigation
    switch (index) {
      case 0:
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Home Clicked")));
        break;
      case 1:
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Search Clicked")));
        break;
      case 2:
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Messages Clicked")));
        break;
      case 3:
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Profile Clicked")));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Dashboard",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black),
          SizedBox(width: 12),
          CircleAvatar(
            backgroundImage: AssetImage("assets/images/Ellipse 1.jpg"),
            radius: 16,
          ),
          SizedBox(width: 12),
        ],
      ),

      // ✅ Main Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Date Filter Clicked')));
                },
                icon: const Icon(Icons.calendar_month, color: Colors.black),
                label: const Text(
                  "Oct 19 - Nov 19",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),

            const SizedBox(height: 20),

            _buildListCard(context, "76 New Candidates to review", Icons.group),
            _buildListCard(context, "Interview Schedule", Icons.calendar_today),
            _buildListCard(context, "28 messages received", Icons.message),

            const SizedBox(height: 25),

            const Text("Job Statistics",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black)),

            const SizedBox(height: 10),

            Row(
              children: [
                _buildTabButton(context, "Overview", true),
                _buildTabButton(context, "View", false),
                _buildTabButton(context, "Applied", false),
              ],
            ),
            const SizedBox(height: 15),

            // ✅ Job Statistics Cards with Images
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: 'Job view',
                    value: '2,342',
                    change: '+6.4%',
                    isPositive: true,
                    imageAsset: 'assets/images/statistics.png',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Job View Clicked')));
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    title: 'Job Applied',
                    value: '654',
                    change: '-0.5%',
                    isPositive: false,
                    imageAsset: 'assets/images/graph.png',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Job Applied Clicked')));
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text("Applicant Status",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black)),

            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/Group 1.png", // replace with your actual image file name
                    height: 110,
                    width: 110,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _StatusItem(color: Colors.orange, label: 'Full Time', value: '63'),
                      _StatusItem(color: Colors.blue, label: 'Part Time', value: '25'),
                      _StatusItem(color: Colors.green, label: 'Remote', value: '12'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ✅ Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 75),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 11.png", height: 75),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 15.png", height: 75),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 14.png", height: 75),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 5.png", height: 75),
            label: '',
          ),
        ],
      ),
    );
  }

  Widget _buildListCard(BuildContext context, String text, IconData icon) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$text Clicked')));
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: ListTile(
          leading: Icon(icon, color: Colors.deepOrange),
          title: Text(text, style: const TextStyle(fontFamily: 'DMSans')),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        ),
      ),
    );
  }

  Widget _buildTabButton(BuildContext context, String text, bool isActive) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: OutlinedButton(
        onPressed: () {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('$text Tab Clicked')));
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: isActive ? Colors.orange[100] : Colors.white,
          side: BorderSide(color: isActive ? Colors.orange : Colors.grey),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(text,
            style: TextStyle(
                color: isActive ? Colors.deepOrange : Colors.black54,
                fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String change,
    required bool isPositive,
    required String imageAsset,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(imageAsset, height: 40),
              const SizedBox(height: 8),
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 6),
              Text(value,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text("This week", style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 6),
              Text(
                change,
                style: TextStyle(
                    color: isPositive ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;
  const _StatusItem(
      {required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 5, backgroundColor: color),
        const SizedBox(width: 4),
        Text(label),
        const SizedBox(width: 4),
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}
