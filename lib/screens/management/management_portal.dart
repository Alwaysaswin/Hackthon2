import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'staff_page.dart';
import 'students_page.dart';
import 'circular_page.dart';

class ManagementPortal extends StatefulWidget {
  const ManagementPortal({super.key});

  @override
  State<ManagementPortal> createState() => _ManagementPortalState();
}

class _ManagementPortalState extends State<ManagementPortal> {
  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      DashboardPage(onNavigate: (index) => setState(() => _currentIndex = index)),
      const StaffPage(),
      const StudentsPage(),
      const CircularPage(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1A237E),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Staff',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Students',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_active),
            label: 'Circulars',
          ),
        ],
      ),
    );
  }
}