import 'package:flutter/material.dart';


void main() {
  runApp(const CompanyProfileApp());
}

class CompanyProfileApp extends StatelessWidget {
  const CompanyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Company Profile',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const CompanyProfilePage(),
    );
  }
}

class CompanyProfilePage extends StatelessWidget {
  const CompanyProfilePage({super.key});



  // Function to handle apply button
  void _applyNow(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Apply action triggered!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.brown[800],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.white),
          const Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "About Company",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            const Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
                  "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
                  "when an unknown printer took a galley of type and scrambled it to make a type specimen book.\n\n"
                  "It is a long established fact that a reader will be distracted by the readable content "
                  "of a page when looking at its layout.",
              style: TextStyle(height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              "Website",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              child: const Text(
                "https://www.google.com",
                style: TextStyle(color: Colors.orange),
              ),
            ),
            const SizedBox(height: 15),
            const InfoItem(title: "Industry", value: "IT Service & Consulting"),
            const InfoItem(title: "Employee size", value: "132,121 Employees"),
            const InfoItem(
                title: "Head office",
                value: "Mountain View, California, Amerika Serikat"),
            const InfoItem(title: "Type", value: "Multinational company"),
            const InfoItem(title: "Since", value: "1998"),
            const InfoItem(
                title: "Specialization",
                value:
                "Search technology, Web computing, Software and Online advertising"),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => _applyNow(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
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
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  final String title;
  final String value;

  const InfoItem({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 3),
          Text(value,
              style: const TextStyle(
                  fontSize: 14, color: Colors.black87, height: 1.3)),
        ],
      ),
    );
  }
}
