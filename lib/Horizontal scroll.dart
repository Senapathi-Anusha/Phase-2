import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myappnew/Recject.dart';
import 'package:myappnew/Swipe%20left.dart';
import 'package:myappnew/apply.dart';


class SwipeNavigationPage extends StatefulWidget {
  const SwipeNavigationPage({super.key});

  @override
  _SwipeNavigationPageState createState() => _SwipeNavigationPageState();
}

class _SwipeNavigationPageState extends State<SwipeNavigationPage> {
  PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        scrollDirection: Axis.horizontal,
        children: const [
          JobCardPage(),
          JobCardScreen(),
          JobCard(),
        ],
      ),
    );
  }
}
