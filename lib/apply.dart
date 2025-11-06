import 'package:flutter/material.dart';

void main() {
  runApp(JobApp());
}

class JobApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Finder',
      debugShowCheckedModeBanner: false,
      home: JobCardScreen(),
    );
  }
}

class JobCardScreen extends StatefulWidget {
  @override
  _JobCardScreenState createState() => _JobCardScreenState();
}

class _JobCardScreenState extends State<JobCardScreen> {
  bool isLiked = false;

  void _onLikePressed() {
    setState(() {
      isLiked = !isLiked;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isLiked ? 'Added to favorites' : 'Removed from favorites')),
    );
  }

  void _onReject() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Job rejected')),
    );
  }

  void _onAccept() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Job accepted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 6.png", height: 74),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 2.png", height: 74),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 7.png", height: 74),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 4.png", height: 74),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 5.png", height: 74),
            label: '',
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.arrow_back),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search",
                          prefixIcon: Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.orange.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(vertical: 0),
                        ),
                      ),
                    ),
                  ),
                  Icon(Icons.notifications),
                  const CircleAvatar(
                    radius: 16,
                    backgroundImage: AssetImage("assets/images/profile.jpg"), // placeholder
                  ),
                ],
              ),
            ),

            // Job Card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [Colors.cyan.shade200, Colors.cyan.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: GestureDetector(
                                onTap: _onLikePressed,
                                child: Icon(
                                  isLiked ? Icons.favorite : Icons.favorite_border,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                            Center(
                              child: Icon(Icons.rocket_launch, size: 80, color: Colors.black54),
                            ),
                            SizedBox(height: 20),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text("20, May 2024"),
                            ),
                            SizedBox(height: 10),
                            Text("Product Designer",
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                            Row(
                              children: [
                                Text("Apple",
                                    style: TextStyle(
                                        fontSize: 18, color: Colors.black87)),
                                SizedBox(width: 8),
                                Icon(Icons.apple, color: Colors.black, size: 20),
                              ],
                            ),
                            SizedBox(height: 10),
                            Wrap(
                              spacing: 10,
                              children: [
                                _buildTag("Part time"),
                                _buildTag("Full time"),
                                _buildTag("Fresher"),
                                _buildTag("Remote"),
                              ],
                            ),
                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  iconSize: 60,
                                  onPressed: _onReject,
                                  icon: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 30,
                                    child: Icon(Icons.close, color: Colors.red, size: 30),
                                  ),
                                ),
                                SizedBox(width: 20),
                                IconButton(
                                  iconSize: 60,
                                  onPressed: _onAccept,
                                  icon: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 30,
                                    child: Icon(Icons.check, color: Colors.green, size: 30),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.2),
      ),
      child: Text(label, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
    );
  }
}
