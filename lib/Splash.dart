import 'package:flutter/material.dart';
import 'package:myappnew/Splash%201.dart';
import 'package:myappnew/Verify1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
    );
  }
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top section with image (SVG, PNG, or Flutter model here)
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE1CC), // Rounded background
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(0),
                  bottomRight: Radius.circular(120),
                ),
              ),
              child: Center(
                // Replace with your asset image or Lottie animation
                child: Image.asset(
                  "assets/images/Relaxed .jpg",
                  height: 220,
                ),
              ),
            ),
            const Spacer(),
            // Welcome Text
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Welcome ',
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 40,
                      fontFamily: 'DMSans',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'to\n',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: '1st ',
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 24,
                      fontFamily: 'DMSans',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'mammuth',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 60),

            // Register Button
            SizedBox(
              width: 220,
              height: 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,MaterialPageRoute(builder: (context) =>  RegisterPage())
                  );
              // Register logic
                },
                child: const Text(
                  "Register",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Login Text Button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already Registered? "),
                TextButton(
                  onPressed: () {
                    // Login logic
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(
                        color: Colors.orange, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
