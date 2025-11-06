import 'package:flutter/material.dart';

void main() {
  runApp(const PaymentApp());
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payment Page',
      debugShowCheckedModeBanner: false,
      home: const PaymentPage(),
    );
  }
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  bool agreeTerms = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final cardController = TextEditingController();
  final expDateController = TextEditingController();
  final cvvController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Payment",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: false,
        actions: const [
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 8),
          CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage("assets/images/profile.jpg"),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTextField("Name", "Alex Meier", nameController),
            buildTextField("Email", "alex@gmail.com", emailController),
            buildTextField("Card Number", "1234 1234 1234 1234", cardController),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: buildTextField("Expire Date", "MM/YY", expDateController),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: buildTextField("CVV", "CVV", cvvController),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      if (agreeTerms) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Payment processing...')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                              Text('Please agree to the terms first.')),
                        );
                      }
                    },
                    child: const Text(
                      "CONTINUE",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.deepOrange,
                      side: const BorderSide(color: Colors.deepOrange, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Payment Canceled')),
                      );
                    },
                    child: const Text(
                      "CANCEL",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, letterSpacing: 0.5),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Checkbox
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Checkbox(
                    activeColor: Colors.deepOrange,
                    value: agreeTerms,
                    onChanged: (val) {
                      setState(() {
                        agreeTerms = val!;
                      });
                    },
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "By clicking this, I agree to terms and conditions",
                      style: TextStyle(fontSize: 13, color: Colors.black87),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        currentIndex: 2, // payment/newsletter tab active
        onTap: (index) {
          switch (index) {
            case 0:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Home Clicked')));
              break;
            case 1:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Search Clicked')));
              break;
            case 2:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Payment Clicked')));
              break;
            case 3:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Add Clicked')));
              break;
            case 4:
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Profile Clicked')));
              break;
          }
        },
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
            icon: Image.asset("assets/images/Menu 3.png", height: 72),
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

  // Reusable input field
  Widget buildTextField(
      String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          labelStyle: const TextStyle(color: Colors.black87, fontSize: 14),
          hintStyle: const TextStyle(color: Colors.grey),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.orange),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.orange),
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    );
  }

