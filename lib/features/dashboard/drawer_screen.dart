import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // transparent background so it can be used as an overlay
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // blurred scrim behind the drawer
          Positioned.fill(
            child: GestureDetector(
              onTap: () => Get.back(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(color: Colors.black.withOpacity(0.18)),
              ),
            ),
          ),

          // Drawer panel aligned to left and full to top
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.82,
              height: MediaQuery.of(context).size.height,
              color: Colors.white,
              child: Column(
                children: [
                  // Header
                  Stack(
                    children: [
                      Container(
                        height: 156,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF0EA5A4), Color(0xFF2BC1B8)],
                          ),
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(22),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.person_outline,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  SizedBox(height: 6),
                                  Text(
                                    'Sarah Johnson',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 18,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'sarah@example.com',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Close button
                      Positioned(
                        right: 8,
                        top: 8,
                        child: GestureDetector(
                          onTap: () => Get.back(),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.close, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        child: Column(
                          children: [
                            _DrawerItem(
                              icon: Icons.person_outline,
                              title: 'My Profile',
                              onTap: () {
                                Get.back();
                                Get.toNamed('/my_profile');
                              },
                            ),
                            _DrawerItem(
                              icon: Icons.menu_book,
                              title: 'My Lessons',
                              onTap: () {
                                Get.back();
                                Get.toNamed('/my_lessons');
                              },
                            ),
                            _DrawerItem(
                              icon: Icons.psychology_rounded,
                              title: 'Knowledge Checks',
                              onTap: () {
                                Get.back();
                                Get.toNamed('/quizzes');
                              },
                            ),
                            const SizedBox(height: 10),

                            // Subscription highlighted
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF3D9),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFFFFE9B8),
                                  ),
                                ),
                                child: ListTile(
                                  leading: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFE6B8),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.workspace_premium,
                                      color: Color(0xFFEF7A1A),
                                    ),
                                  ),
                                  title: const Text(
                                    'Subscription',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  trailing: const Icon(
                                    Icons.chevron_right,
                                    color: Colors.black26,
                                  ),
                                  onTap: () {
                                    Get.back();
                                    Get.toNamed('/subscription');
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),
                            _DrawerItem(
                              icon: Icons.settings_outlined,
                              title: 'Settings',
                              onTap: () {
                                Get.back();
                                Get.toNamed('/settings');
                              },
                            ),
                            _DrawerItem(
                              icon: Icons.help_outline,
                              title: 'Help & Support',
                              onTap: () {
                                Get.back();
                                Get.toNamed('/help');
                              },
                            ),

                            const SizedBox(height: 18),
                            // Logout
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: ListTile(
                                leading: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFEBEB),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.logout,
                                    color: Color(0xFFEA6B6B),
                                  ),
                                ),
                                title: const Text(
                                  'Log Out',
                                  style: TextStyle(
                                    color: Color(0xFFEA6B6B),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                onTap: () {
                                  Get.back();
                                  Get.offAllNamed('/login');
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.title,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFF1FCFB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF0EA5A4)),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right, color: Colors.black26),
      onTap: onTap,
    );
  }
}
