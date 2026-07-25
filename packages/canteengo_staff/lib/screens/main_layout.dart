import 'package:flutter/material.dart';
import 'package:canteengo_core/canteengo_core.dart';
import 'dashboard_screen.dart';
import 'order_management_screen.dart';
import 'menu_management_screen.dart';

class StaffMainLayout extends StatefulWidget {
  const StaffMainLayout({super.key});

  @override
  State<StaffMainLayout> createState() => _StaffMainLayoutState();
}

class _StaffMainLayoutState extends State<StaffMainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    OrderManagementScreen(),
    MenuManagementScreen(),
    Center(child: Text('Settings')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryGreen,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu_outlined), label: 'Menu'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}
