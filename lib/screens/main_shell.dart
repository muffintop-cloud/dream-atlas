import 'package:dream_atlas/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:dream_atlas/screens/home_screen.dart';
import 'package:dream_atlas/screens/journal_screen.dart';
import 'package:dream_atlas/screens/insights_screen.dart';
import 'package:dream_atlas/screens/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;
  final List<Widget> screens = const [
    HomeScreen(),
    JournalScreen(),
    InsightsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: AppColors.card),
        child: BottomNavigationBar(
          selectedItemColor: AppColors.primary,
          unselectedItemColor: const Color.fromARGB(255, 121, 108, 173),
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.nightlight), label: 'Sky'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Journal'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Insights'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
