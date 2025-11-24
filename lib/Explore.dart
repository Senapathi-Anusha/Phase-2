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
        fontFamily: 'DMSans',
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
            icon: const Icon(Icons.notifications, color: Colors.black),
          ),
          const CircleAvatar(
            backgroundImage: NetworkImage("assets/images/profile.jpg"),
            radius: 16,
          ),
          const SizedBox(width: 12),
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
                prefixIcon: const Icon(Icons.search, color: Colors.black),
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
                prefixIcon: const Icon(Icons.location_on, color: Colors.black),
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
                CategoryCard(
                  color: const Color(0xFFB9E2F3),
                  title: "Technology & IT",
                  imageWidget: const CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/pie chart.png"),
                  ),
                  onTap: () => _onCategorySelected("Technology & IT", context),
                ),
                CategoryCard(
                  color: const Color(0xFFE1D3FE),
                  title: "Design & Creative",
                  imageWidget: const CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/vector.png"),
                  ),
                  onTap: () => _onCategorySelected("Design & Creative", context),
                ),
                CategoryCard(
                  color: const Color(0xFFCCF0C0),
                  title: "Marketing & Sales",
                  imageWidget: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/market.png",)
                  ),
                  onTap: () => _onCategorySelected("Marketing & Sales", context),
                ),
                CategoryCard(
                  color: const Color(0xFFFEEAA5),
                  title: "Business & Finance",
                  imageWidget: CircleAvatar(
                   backgroundColor: Colors.white,
                   backgroundImage: AssetImage("assets/images/investing.png"),
                ),
                  onTap: () => _onCategorySelected("Business & Finance", context),
                ),
                CategoryCard(
                  color: const Color(0xFFFFCFD5),
                  title: "Healthcare & Medicine",
                  imageWidget: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/health.png"),
                  ),
                  onTap: () => _onCategorySelected("Healthcare & Medicine", context),
                ),
                CategoryCard(
                  color: const Color(0xFFF0F0F0),
                  title: "See More",
                  imageWidget: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/more.png",),
                  ),
                  onTap: () => _onCategorySelected("See More", context),
                ),
              ],
            ),


            const SizedBox(height: 24),

            const Text("Popular Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  Chip(label: Text("Operations")),
                  SizedBox(width: 8),
                  Chip(label: Text("UI/UX Design")),
                  SizedBox(width: 8),
                  Chip(label: Text("Cybersecurity")),
                  SizedBox(width: 8),
                  Chip(label: Text("Operations")),
                ],
              ),
            ),


            const SizedBox(height: 24),

            // Recent Job List
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Recent Job List", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                GestureDetector(
                  onTap: () => _viewAllJobs(context),
                  child: const Text("See All", style: TextStyle(color: Colors.deepOrange)),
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
                      child: Image.asset(
                        'assets/images/SE.png', // 🔹 replace with your actual image path
                        height: 50,                    // adjust the size as needed
                        width: 50,
                                   // optional: applies tint like the icon color
                      ),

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
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        onTap: (index) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Tab $index clicked')));
        },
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
  final String title;
  final Widget imageWidget;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.color,
    required this.title,
    required this.imageWidget,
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



