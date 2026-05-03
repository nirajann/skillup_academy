import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'courses_screen.dart';
import 'calendar_screen.dart';
import 'notifications_screen.dart';
import 'account_screen.dart';
import 'search_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    CoursesScreen(),
    SearchScreen(),
    NotificationsScreen(),
    AccountScreen(),
  ];

  void changeTab(int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(
          key: ValueKey<int>(selectedIndex),
          child: pages[selectedIndex],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.dark,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 18,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: selectedIndex,
          height: 72,
          backgroundColor: AppColors.dark,
          indicatorColor: AppColors.blue.withOpacity(0.18),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: changeTab,
          destinations: const [
            NavigationDestination(
              selectedIcon: Icon(Icons.home_rounded, color: AppColors.blue),
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.menu_book_rounded, color: AppColors.blue),
              icon: Icon(Icons.menu_book_outlined),
              label: 'Course',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.search_rounded, color: AppColors.blue),
              icon: Icon(Icons.search_rounded),
              label: 'Search',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.message_rounded, color: AppColors.blue),
              icon: Icon(Icons.message_outlined),
              label: 'Message',
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.person_rounded, color: AppColors.blue),
              icon: Icon(Icons.person_outline_rounded),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}