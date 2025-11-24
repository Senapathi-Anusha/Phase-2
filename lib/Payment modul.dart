import 'package:flutter/material.dart';

void main() {
  runApp(const PaymentApp());
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const PaymentPage(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  bool agree = false;
  int selectedIndex = 2; // Middle icon selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------------- TOP BAR ----------------
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Payment",
          style: TextStyle(
              color: Colors.black,
              fontSize: 22,
              fontWeight: FontWeight.w900),
        ),
        actions: [
          const Icon(Icons.notifications,
              color: Colors.black, size: 28),
          const SizedBox(width: 15),
          CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage("assets/images/profile.jpg"),
          ),
          const SizedBox(width: 15),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text("Name"),
            const SizedBox(height: 8),
            _buildInput("Alex Meier"),

            const SizedBox(height: 20),
            const Text("Email"),
            const SizedBox(height: 8),
            _buildInput("alex@gmail.com"),

            const SizedBox(height: 20),
            const Text("Card Number"),
            const SizedBox(height: 8),
            _buildInput("1234  1234  1234  1234"),

            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Expire Date"),
                      const SizedBox(height: 8),
                      _buildInput("MM/YY"),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("CVV"),
                      const SizedBox(height: 8),
                      _buildInput("CVV"),
                    ],
                  ),
                )
              ],
            ),

            const SizedBox(height: 20),

            // ---------------- BUTTONS ----------------
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Continue Clicked")));
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        padding: const EdgeInsets.symmetric(vertical: 21),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6))),
                    child: const Text(
                      "CONTINUE",
                      style:
                      TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Cancel Pressed")));
                    },
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.orange),
                        padding: const EdgeInsets.symmetric(vertical: 21),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6))),
                    child: const Text(
                      "CANCEL",
                      style:
                      TextStyle(color: Colors.deepOrange, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // ---------------- AGREEMENT ----------------
            Row(
              children: [
                Checkbox(
                    value: agree,
                    activeColor: Colors.orange,
                    onChanged: (v) {
                      setState(() {
                        agree = v!;
                      });
                    }),
                const Expanded(
                  child: Text(
                      "By clicking this, I agree to terms and conditions",
                      style: TextStyle(fontSize: 13)),
                )
              ],
            ),
          ],
        ),
      ),

      // ---------------- BOTTOM NAV BAR ----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,

        items: [
          BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 1.png", height: 75),
              label: ""),
          BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 2.png", height: 75),
              label: ""),
          BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 3.png", height: 75),
              label: ""),
          BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 4.png", height: 75),
              label: ""),
          BottomNavigationBarItem(
              icon: Image.asset("assets/images/Menu 5.png", height: 75),
              label: ""),
        ],
      ),
    );
  }

  // ---------------- Input Box Builder ----------------
  Widget _buildInput(String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange.withOpacity(0.6)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        decoration: InputDecoration(
            hintText: hint, border: InputBorder.none),
      ),
    );
  }
}
