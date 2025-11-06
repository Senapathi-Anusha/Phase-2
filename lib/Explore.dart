import 'package:flutter/material.dart';

void main() {
  runApp(const JobFinderApp());
}

class JobFinderApp extends StatelessWidget {
  const JobFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _searchJobs(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Search button pressed")),
    );
  }

  void _openNotifications(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Notifications opened")),
    );
  }

  void _viewAllJobs(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Viewing all jobs...")),
    );
  }

  void _onCategorySelected(String category, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Selected category: $category")),
    );
  }

  void _onJobTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Job details opened")),
    );
  }

  void _onNavItemTap(int index, BuildContext context) {
    const items = ["Home", "Search", "Applications", "Add Job", "Profile"];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${items[index]} tapped")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Welcome, Orlando!",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => _openNotifications(context),
            icon: const Icon(Icons.notifications_none, color: Colors.black),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search, color: Colors.orange),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Country search
            TextField(
              decoration: InputDecoration(
                hintText: 'Search Country',
                prefixIcon: const Icon(Icons.location_on_outlined, color: Colors.orange),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 25),

            const Text("Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),

            // Categories grid
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                CategoryCard(color: Colors.blue[100]!, icon: Icons.computer, title: "Technology & IT", onTap: () => _onCategorySelected("Technology & IT", context)),
                CategoryCard(color: Colors.purple[100]!, icon: Icons.design_services, title: "Design & Creative", onTap: () => _onCategorySelected("Design & Creative", context)),
                CategoryCard(color: Colors.green[100]!, icon: Icons.campaign, title: "Marketing & Sales", onTap: () => _onCategorySelected("Marketing & Sales", context)),
                CategoryCard(color: Colors.yellow[100]!, icon: Icons.business_center, title: "Business & Finance", onTap: () => _onCategorySelected("Business & Finance", context)),
                CategoryCard(color: Colors.pink[100]!, icon: Icons.medical_services, title: "Healthcare & Medicine", onTap: () => _onCategorySelected("Healthcare & Medicine", context)),
                CategoryCard(color: Colors.grey[300]!, icon: Icons.more_horiz, title: "See More", onTap: () => _onCategorySelected("See More", context)),
              ],
            ),

            const SizedBox(height: 25),

            const Text("Popular Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: const [
                Chip(label: Text("Operations")),
                Chip(label: Text("UI/UX Design")),
                Chip(label: Text("Cybersecurity")),
                Chip(label: Text("Operations")),
              ],
            ),

            const SizedBox(height: 25),

            // Recent Job List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Recent Job List", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                GestureDetector(
                  onTap: () => _viewAllJobs(context),
                  child: const Text("See All", style: TextStyle(color: Colors.orange)),
                ),
              ],
            ),
            const SizedBox(height: 10),

            GestureDetector(
              onTap: () => _onJobTap(context),
              child: Container(
                padding: const EdgeInsets.all(15),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.orange),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.work_outline, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Software Engineer",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 5),
                          const Text("\$10–13k/month", style: TextStyle(color: Colors.black54)),
                          const SizedBox(height: 5),
                          Wrap(
                            spacing: 8,
                            children: const [
                              JobTag(label: "Fresher"),
                              JobTag(label: "Part Time"),
                              JobTag(label: "Full Time"),
                            ],
                          )
                        ],
                      ),
                    ),
                    const Icon(Icons.bookmark_border, color: Colors.orange),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.deepOrange,
        onTap: (index) => _onNavItemTap(index, context),
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 8.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 7.png", height: 72),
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

class CategoryCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black, size: 28),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class JobTag extends StatelessWidget {
  final String label;
  const JobTag({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.orange),
      ),
    );
  }
}
