import 'package:flutter/material.dart';
import 'package:myappnew/Notification%20Preference.dart';
import 'package:myappnew/manage%20subscription.dart';

void main() {
  runApp(const ProfileSettingPage());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Settings',
      theme: ThemeData(
        fontFamily: 'DMSans',
        primarySwatch: Colors.deepOrange,
      ),
      home: const ProfileSettingPage(),
    );
  }
}

class ProfileSettingPage extends StatelessWidget {
  const ProfileSettingPage({super.key});

  void _manageSubscriptions(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ManageSubscriptionPage(), // 👈 The page you want to open
      ),
    );
  }

  void _updateCV(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Update CV tapped')),
    );
  }

  void _notificationPreferences(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationPreferencePage(), // 👈 The page you want to open
      ),
    );
  }

  void _deleteAccount(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete your account?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Account deleted')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile Setting',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3EF),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage("assets/images/profile.jpg"),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Orlando Diggs',
                        style: TextStyle(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('UI / UX Designer'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Options List
      ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: 4,
        separatorBuilder: (context, index) => Divider(),
        itemBuilder: (context, index) {
          final items = [
            {
              "icon": Icons.account_balance_wallet_outlined,
              "text": "Manage Subscriptions",
              "color": Colors.deepOrange,
              "action": () => _manageSubscriptions(context),
            },
            {
              "icon": Icons.description_outlined,
              "text": "Update CV",
              "color": Colors.black,
              "action": () => _updateCV(context),
            },
            {
              "icon": Icons.notifications_none,
              "text": "Notification Preferences",
              "color": Colors.black,
              "action": () => _notificationPreferences(context),
            },
            {
              "icon": Icons.delete_outline,
              "text": "Delete Account",
              "color": Colors.black,
              "action": () => _deleteAccount(context),
            },
          ];

          return InkWell(
            onTap: items[index]["action"] as void Function(),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Row(
                children: [
                  Icon(
                    items[index]["icon"] as IconData,
                    color: Colors.black,
                  ),
                  SizedBox(width: 12),
                  Text(
                    items[index]["text"] as String,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: items[index]["color"] as Color,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      )
        ]
      )
      ),


      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 4,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.deepOrange,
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
}