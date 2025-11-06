import 'package:flutter/material.dart';

void main() {
  runApp(AboutCompanyPage());
}

class AboutCompanyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AboutCompanyScreen(),
    );
  }
}

class AboutCompanyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top Section (Brown Header)
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.brown[900],
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.arrow_back, color: Colors.white),
                    Text(
                      ' ',
                      style: TextStyle(color: Colors.white),
                    ),
                    Row(
                      children: [
                        Icon(Icons.notifications_none, color: Colors.white),
                        SizedBox(width: 10),
                        CircleAvatar(
                          radius: 16,
                          backgroundImage: AssetImage('assets/images/profile.png'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom White Section with Info
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                transform: Matrix4.translationValues(0, -20, 0),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'About Company',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.\n\nIt is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 20),

                    // Website
                    Text('Website',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text(
                      'https://www.google.com',
                      style: TextStyle(color: Colors.orange),
                    ),
                    SizedBox(height: 20),

                    // Industry
                    Text('Industry',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('IT Service & Consulting'),
                    SizedBox(height: 20),

                    // Employee Size
                    Text('Employee size',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('132,121 Employees'),
                    SizedBox(height: 20),

                    // Head Office
                    Text('Head office',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('Mountain View, California, Amerika Serikat'),
                    SizedBox(height: 20),

                    // Type
                    Text('Type', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('Multinational company'),
                    SizedBox(height: 20),

                    // Since
                    Text('Since', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('1998'),
                    SizedBox(height: 20),

                    // Specialization
                    Text('Specialization',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text(
                        'Search technology, Web computing, Software and Online advertising'),
                    SizedBox(height: 40),

                    // Apply Now Button
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          padding: EdgeInsets.symmetric(
                              horizontal: 100, vertical: 21),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Application Submitted!"),
                            ),
                          );
                        },
                        child: Text(
                          'APPLY NOW',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
