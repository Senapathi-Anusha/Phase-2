import 'package:flutter/material.dart';

void main() {
  runApp(const PaymentApp());
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PaymentPage(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
    );
  }
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final TextEditingController _nameController =
  TextEditingController(text: "Alex Meier");
  final TextEditingController _emailController =
  TextEditingController(text: "alex@gmail.com");
  final TextEditingController _cardController =
  TextEditingController(text: "1234 1234 1234 1234");
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  bool _isChecked = false;
  bool _isInvalidCard = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Payment",
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w900,
                fontSize: 20)),
        centerTitle: false,
        actions: const [
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundImage: NetworkImage("assets/images/profile.jpg"),
            radius: 18,
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildLabel("Name"),
            buildInput(_nameController, hint: "Alex Meier"),
            const SizedBox(height: 16),
            buildLabel("Email"),
            buildInput(_emailController, hint: "alex@gmail.com"),
            const SizedBox(height: 16),
            buildLabel("Card Number"),
            TextField(
              controller: _cardController,
              decoration: InputDecoration(
                hintText: "1234 1234 1234 1234",
                hintStyle: const TextStyle(color: Colors.grey),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  BorderSide(color: _isInvalidCard ? Colors.red : Colors.orange),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  BorderSide(color: _isInvalidCard ? Colors.red : Colors.orange),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _isInvalidCard = value.length != 19;
                });
              },
            ),
            if (_isInvalidCard)
              const Padding(
                padding: EdgeInsets.only(top: 4, left: 8),
                child: Text("Card number is invalid",
                    style: TextStyle(color: Colors.red, fontSize: 12)),
              ),
            const SizedBox(height: 20),

            // Expiry and CVV
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildLabel("Expire Date"),
                      buildInput(_expiryController, hint: "MM/YY"),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildLabel("CVV"),
                      buildInput(_cvvController, hint: "CVV"),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                      padding: const EdgeInsets.symmetric(vertical: 22),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Continue Clicked")),
                      );
                    },
                    child: const Text("CONTINUE",
                        style: TextStyle(color: Colors.white, fontSize: 14)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.deepOrange,
                      side: const BorderSide(color: Colors.deepOrange),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 22),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Cancel Clicked")),
                      );
                    },
                    child: const Text("CANCEL",
                        style:
                        TextStyle(color: Colors.deepOrange, fontSize: 14)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Checkbox
            Row(
              children: [
                Checkbox(
                  activeColor: Colors.deepOrange,
                  value: _isChecked,
                  onChanged: (value) {
                    setState(() => _isChecked = value!);
                  },
                ),
                const Expanded(
                  child: Text(
                    "By clicking this, I agree to terms and conditions",
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.deepOrange,
        currentIndex: 2,
        onTap: (index) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Clicked on tab $index")),
          );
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

  Widget buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(
          fontWeight: FontWeight.bold, color: Colors.black, fontSize: 13),
    ),
  );

  Widget buildInput(TextEditingController controller, {required String hint}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.orange),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.orange),
        ),
      ),
    );
  }

