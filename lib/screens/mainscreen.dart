import 'package:aestive/screens/create-post.dart';
import 'package:aestive/screens/home_screen.dart';
import 'package:aestive/screens/profile.dart';
import 'package:aestive/screens/search.dart';
import 'package:aestive/widgets/custom-nav-bar.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeGalleryScreen(),
    CreatePostScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF19305B),

      body: IndexedStack(index: currentIndex, children: screens),

      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
        },
      ),
    );
  }
}
