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
      home: const JobCard(),
      theme: ThemeData(
        fontFamily: 'DMSans'
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  const JobCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,

        // ---------------- TOP BAR ----------------
        body: SingleChildScrollView(
          child: Column(
            children: [
              InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
              child:const SizedBox(height: 40),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.arrow_back, size: 26),

                    Row(
                      children: [
                        const Icon(Icons.notifications, size: 26),
                        const SizedBox(width: 12),
                        CircleAvatar(
                          radius: 18,
                          backgroundImage:
                          AssetImage("assets/images/profile.jpg"),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height:25),

              // ---------------- SEARCH BAR ----------------
              Container(
                margin: const EdgeInsets.only(left:15,right:15,bottom: 30,top: 20),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 45,
                decoration: BoxDecoration(
                  color: const Color(0xfff8f2e9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    print("Searching: $value"); // Add your search logic
                  },
                ),
              ),

              // ---------------- CARD ----------------
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                height: 430,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6FCFD),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Stack(
                  children: [
                    // Wavy background
                    Positioned.fill(
                      child: Image.asset(
                        "assets/images/rec.png",
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned(
                      top: 20,
                      right: 20,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.redAccent,
                        child: IconButton(
                          icon: const Icon(Icons.favorite,
                              color: Colors.white, size: 15),
                          onPressed: () {
                            print("Added to favorites");
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Image.asset(
                          "assets/images/rocket.png",
                          height: 150,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 160,
                      left: 20,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xffffe5c2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "20,May2024",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 200,
                      left: 20,
                      child: const Text(
                        "Product\nDesigner",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 220,
                      right: 20,
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/apple.png",
                            width: 40, // adjust size as needed
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "Apple",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),


                    // Job tags
                    Positioned(
                      top: 280,
                      left: 20,
                      child: Row(
                        children: [
                          _buildTag("Part time"),
                          const SizedBox(width: 10),
                          _buildTag("Full time"),
                          const SizedBox(width: 10),
                          _buildSelectedTag("Fresher"),
                        ],
                      ),
                    ),

                    Positioned(
                      top: 330,
                      left: 20,
                      child: _buildTag("Remote"),
                    ),

                    Positioned(
                      bottom: 30,
                      left: 0,
                      right: 350,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: List.generate(
                              4,
                                  (index) => Container(
                                margin:
                                const EdgeInsets.symmetric(horizontal: 4),
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: index == 0
                                      ? Colors.white
                                      : Colors.white54,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ---------------- REJECT BUTTON ----------------
                    Positioned(
                      bottom: 10,
                      left: 300,
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: const Icon(Icons.close,
                              color: Colors.red, size: 28),
                          onPressed: () {
                            print("Rejected");
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),

                    Positioned(
                      bottom: 10,
                      right: 20,
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: const Icon(Icons.check,
                              color: Colors.green, size: 30),
                          onPressed: () {
                            print("Accepted");
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ---------------- BOTTOM NAV BAR ----------------
        bottomNavigationBar: Container(
          height: 70,
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, -2),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navImageButton("assets/images/Menu 6.png", "Home"),
              _navImageButton("assets/images/Menu 2.png", "Search"),
              _navImageButton("assets/images/Menu 7.png", "Jobs"),
              _navImageButton("assets/images/Menu 4.png", "Post"),
              _navImageButton("assets/images/Menu 5.png", "Profile"),
            ],
          ),
        )
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.2),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}



Widget _buildTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      border: Border.all(color: Color(0xFFFFDEC8)),
      borderRadius: BorderRadius.circular(20),
      color: Colors.white.withOpacity(0.2),
    ),
    child: Text(
      text,
      style: const TextStyle(color: Colors.white),
    ),
  );
}
Widget _buildSelectedTag(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: const Color(0xffffe5c2),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(color: Colors.black),
    ),
  );
}
Widget _navImageButton(String asset, String label) {
  return InkWell(
    onTap: () {
      print("$label clicked");
    },
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(asset,height:65)
      ],
    ),
  );
}

