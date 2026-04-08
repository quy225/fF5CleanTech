//DONE

import 'package:flutter/material.dart';

import 'event_community_screen.dart';
import 'home_map_screen.dart';
import 'notification_screen.dart'; // 👉 thêm
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.username, required this.onLogout});

  final String username;
  final VoidCallback onLogout;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔥 BODY
      body: IndexedStack(
        index: _index,
        children: [
          const HomeMapScreen(), // 0
          const NotificationScreen(), // 👉 1 (đã sửa)
          const EventCommunityScreen(), // 2
          ProfileScreen(
            username: widget.username,
            onLogout: widget.onLogout,
          ), // 3
        ],
      ),

      // 🔥 BOTTOM NAV
      bottomNavigationBar: Container(
        height: 70,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2D8CF0), Color(0xFF4DA3FF)],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home, 0),
            _navItem(Icons.campaign, 1), // 👉 notification
            _navItem(Icons.camera_alt, 2),
            _navItem(Icons.person, 3),
          ],
        ),
      ),
    );
  }

  // 🔥 ITEM NAV
  Widget _navItem(IconData icon, int index) {
    final isSelected = _index == index;

    return GestureDetector(
      onTap: () => setState(() => _index = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(isSelected ? 1.2 : 1.0),
        child: Icon(
          icon,
          size: 26,
          color: isSelected ? const Color(0xFF6A1B9A) : Colors.white,
        ),
      ),
    );
  }
}
