import 'package:flutter/material.dart';

void main() {
  runApp(NewCandidatesApp());
}

class NewCandidatesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewCandidatesPage(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
    );
  }
}

class NewCandidatesPage extends StatefulWidget {
  @override
  State<NewCandidatesPage> createState() => _NewCandidatesPageState();
}

class _NewCandidatesPageState extends State<NewCandidatesPage> {
  final List<Map<String, String>> candidates = [
    {
      "name": "John Doe",
      "role": "Product Designer",
      "image": "assets/images/Ellipse.jpg"
    },
    {
      "name": "Jane Smith",
      "role": "UI Designer",
      "image": "assets/images/Claudia 2.jpg"
    },
    {
      "name": "Bob Johnson",
      "role": "Software Engineer",
      "image": "assets/images/Ellipse 3.jpg"
    },
    {
      "name": "Liam Turner",
      "role": "Product Designer",
      "image": "assets/images/Ellipse 4.jpg"
    },
    {
      "name": "Grace Collins",
      "role": "Product Designer",
      "image": "assets/images/Ellipse 5.jpg"
    },
    {
      "name": "Sophia Bennett",
      "role": "Product Designer",
      "image": "assets/images/Ellipse 6.jpg"
    },
  ];

  String selectedFilter = "All";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
          CircleAvatar(
              backgroundImage: AssetImage("assets/images/Ellipse 1.jpg")),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "New candidates",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                PopupMenuButton<String>(
                  offset: Offset(0, 40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onSelected: (value) {
                    setState(() {
                      selectedFilter = value;
                    });
                  },
                  itemBuilder: (context) =>
                  [
                    PopupMenuItem(
                      value: "Applied",
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Applied"),
                          Icon(Icons.arrow_forward_ios, size: 14),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: "Visited",
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Visited"),
                          Icon(Icons.arrow_forward_ios, size: 14),
                        ],
                      ),
                    ),
                  ],
                  child: OutlinedButton.icon(
                    onPressed: null,
                    icon: Icon(Icons.filter_list),
                    label: Text("Filter",style: TextStyle(color: Colors.black),),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: candidates.length,
                itemBuilder: (context, index) {
                  final candidate = candidates[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                    color: Colors.orange.shade50,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(candidate["image"]!),
                      ),
                      title: Text(candidate["name"]!,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(candidate["role"]!),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(color: Colors.orange),
                          ),
                        ),
                        onPressed: () {},
                        child: Text("View",style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.deepOrange,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 11.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 15.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 14.png", height: 72),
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

