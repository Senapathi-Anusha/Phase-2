import 'package:flutter/material.dart';

void main() {
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Messages',
      theme: ThemeData(
          fontFamily: 'Poppins',
        primarySwatch: Colors.orange,
      ),
      home: MessagesPage(),
    );
  }
}

class MessagesPage extends StatelessWidget {
  final List<Map<String, dynamic>> chats = [
    {
      "name": "Gustauv Semalam",
      "message": "Lorem Ipsum is not simply random text.",
      "time": "2m ago",
      "status": "Read",
      "image": "assets/images/Ellipse.jpg",
    },
    {
      "name": "Claudia Surr",
      "message": "Ok, lorem Ipsum is that it has..",
      "time": "35m ago",
      "status": "Unread",
      "image": "assets/images/Claudia.jpg",
    },
    {
      "name": "Claudia Surr",
      "message": "Ok, lorem Ipsum is that it has..",
      "time": "04hr ago",
      "status": "Pending",
      "image": "assets/images/Claudia 2.jpg",
    },
    {
      "name": "Gustauv Semalam",
      "message": "Loreum Ipsum is not simply random text",
      "time": "2m ago",
      "status": "Read",
      "image": "assets/images/Ellipse 1.jpg",
    },
    {
      "name": "Claudia Surr",
      "message": "Ok, lorem Ipsum is that it has..",
      "time": "35m ago",
      "status": "Unread",
      "image": "assets/images/Claudia.jpg",
    },
    {
      "name": "Claudia Surr",
      "message": "Ok, lorem Ipsum is that it has..",
      "time": "04hr ago",
      "status": "Pending",
      "image":"assets/images/Claudia 2.jpg",
    },
  ];

  Icon getStatusIcon(String status) {
    switch (status) {
      case "Read":
        return Icon(Icons.check, color: Colors.green, size: 16);
      case "Unread":
        return Icon(Icons.check, color: Colors.grey, size: 16);
      case "Pending":
        return Icon(Icons.access_time, color: Colors.orange, size: 16);
      default:
        return Icon(Icons.check, size: 16);
    }
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Read":
        return Colors.green;
      case "Unread":
        return Colors.grey;
      case "Pending":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text(
          "Messages",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundImage:
              NetworkImage("assets/images/Ellipse 1.jpg"),
              radius: 16,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search message..",
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.orange.shade50,
                contentPadding: EdgeInsets.symmetric(
                    vertical: 0, horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Chat List
          Expanded(
            child: ListView.builder(
              itemCount: chats.length * 2, // Duplicate to show multiple
              itemBuilder: (context, index) {
                final chat = chats[index % chats.length];
                return GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('Opening chat with ${chat["Claudia Surr"]}')),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Stack(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(chat["image"]),
                            radius: 24,
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      title: Text(
                        chat["name"],
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      subtitle: Text(
                        chat["message"],
                        style: TextStyle(color: Colors.grey[600]),
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            chat["time"],
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          SizedBox(height: 4),
                          getStatusIcon(chat["status"]),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // Floating button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("New chat button clicked!")),
          );
        },
        label: Text(
          "New Chat",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        icon: Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.orange,
      ),

      // Bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {},
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 16.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 15.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 13.png", height: 72),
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