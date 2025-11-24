import 'package:flutter/material.dart';
import 'package:myappnew/Payment%20modul.dart';

void main() {
  runApp(const GetPremiumApp());
}

class GetPremiumApp extends StatelessWidget {
  const GetPremiumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Get Premium',
      debugShowCheckedModeBanner: false,
      home: const GetPremiumPage(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
    );
  }
}

class GetPremiumPage extends StatelessWidget {
  const GetPremiumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Close Button
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.deepOrange),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 10),

              // Header Text
              const Text(
                "Get Premium",
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Colors.deepOrange),
              ),
              const SizedBox(height: 10),
              const Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF666666), fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 30),

              // Illustration
              Image.network(
                "assets/images/Gift.png",
                height: 150,
              ),
              const SizedBox(height: 30),

              // Starter Plan
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Starter Plan Selected')),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.deepOrange),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Starter",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepOrange,
                                fontSize: 16),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "First 3 days free - Then €15/Month",
                            style: TextStyle(color: Colors.orange, fontSize: 13),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        child: const Text(
                          "Best Value",
                          style: TextStyle(
                              color: Colors.deepOrange,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Business Plan
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Business Plan Selected')),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Business",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                            fontSize: 16),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "First 7 days free - Then €80/Month",
                        style: TextStyle(color: Colors.orange, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Start Free Trial Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                      Text('3-Day Free Trial Started! Enjoy Premium Access.'),
                    ),
                  );
                },
                child: const Text(
                  "START 3-DAY FREE TRIAL",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5),
                ),
              ),
              
              const SizedBox(height: 20),

              // Terms and Policy Text
              const Text.rich(
                TextSpan(
                  text: "By placing this order, you agree to the ",
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                  children: [
                    TextSpan(
                        text: "Terms of Service ",
                        style: TextStyle(
                            color: Colors.orange,
                            decoration: TextDecoration.underline)),
                    TextSpan(text: "and "),
                    TextSpan(
                        text: "Privacy Policy",
                        style: TextStyle(
                            color: Colors.orange,
                            decoration: TextDecoration.underline)),
                    TextSpan(
                        text:
                        ". Subscription automatically renews unless auto-renew is turned off at least 24-hours before the end of the current period."),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
