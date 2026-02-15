import 'package:flutter/material.dart';
import 'package:study_more/features/dashboard/home_screen.dart';
import 'package:study_more/features/lessons_screen/lessons_screen.dart';
import 'package:study_more/features/profile/profile_screen.dart';
import 'package:study_more/features/quizzes_screen/quizzes_screen.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    LessonsScreen(),
    QuizzesScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  index: 0,
                  icon: Icons.home_rounded,
                  label: 'Home',
                ),
                _buildNavItem(
                  index: 1,
                  icon: Icons.book_rounded,
                  label: 'Lessons',
                ),
                _buildNavItem(
                  index: 2,
                  icon: Icons.psychology_rounded, // বা Icons.quiz_rounded
                  label: 'Quizzes',
                  activeColor: const Color(0xFF0EA5A4), // quizzes_screen-এর teal
                ),
                _buildNavItem(
                  index: 3,
                  icon: Icons.person_rounded,
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    Color? activeColor,
  }) {
    final isActive = _selectedIndex == index;
    final defaultColor = const Color(0xFF94A3B8);
    final activeTextColor = const Color(0xFF1A2332);
    final teal = const Color(0xFF0EA5A4);

    final color = isActive ? (activeColor ?? teal) : defaultColor;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFE6F7F7) : null,
          borderRadius: BorderRadius.circular(16),
          gradient: isActive
              ? const LinearGradient(
            colors: [Color(0xFFE6F7F7), Color(0xFFD1F0EF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: isActive ? activeTextColor : const Color(0xFF1A2332),
              ),
            ),
          ],
        ),
      ),
    );
  }
}