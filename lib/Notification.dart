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
      title: 'Notifications Page',
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
      home: const NotificationsPage(),
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read')),
              );
            },
            child: const Text(
              'Read all',
              style: TextStyle(color: Colors.orange, fontSize: 16),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationCard(
            context,
            imagePath: "assets/images/Google.png",
            title: 'Application sent',
            subtitle:
            'Applications for Google inc have entered for company review',

            buttonText: 'Application details',
            time: '25 min',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Viewing Application details')),
              );
            },
          ),
          const SizedBox(height: 16),
          _buildNotificationCard(
            context,
            imagePath: "assets/images/Dribbble.png",
            title: 'Your job notification',
            subtitle:
            'Brandon, there are 10+ new jobs for UI/UX Designer in Germany',
            trailing: Icon(Icons.more_vert),
            buttonText: 'See new job',
            time: '1 Hour',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Viewing new job')),
              );
            },
          ),
          const SizedBox(height: 16),
          _buildNotificationCard(
            context,
            imagePath: "assets/images/Twitter.png",
            title: 'Twitter inc',
            subtitle:
            'is looking for a UI/UX Designer. Check out this and 9 other job recommendations',
            buttonText: 'See job',
            time: '6 Hours',
            trailing: Icon(Icons.more_vert),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Viewing Twitter job')),
              );
            },
          ),
          const SizedBox(height: 16),
          _buildNotificationCard(
            context,
            imagePath: "assets/images/facebook.png",
            title: 'Facebook',
            subtitle:
            'Check out 5 jobs similar to the one you saw recently: UI/UX Designer on Facebook',
            buttonText: 'See job',
            time: '1 Day',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Viewing Facebook jobs')),
              );
            },
          ),
        ],
      ),
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Colors.deepOrange,
          unselectedItemColor: Colors.deepOrange,
          showSelectedLabels: false,
          showUnselectedLabels: false,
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
              icon: Image.asset("assets/images/Menu 4.png", height: 72),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 10.png", height: 72),
              label: '',
            ),
          ],
        ),
      );
}



Widget _buildNotificationCard(
      BuildContext context, {
        required String imagePath,
        required String title,
        required String subtitle,
        required String buttonText,
        required String time,
        required VoidCallback onPressed,
        Widget? trailing,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagePath, width: 40, height: 40, fit: BoxFit.cover),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black87, fontSize: 14),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: onPressed,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(buttonText,
                      style: const TextStyle(color: Colors.black)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}




