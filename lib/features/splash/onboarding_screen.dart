// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class OnboardingScreen extends StatelessWidget {
//   const OnboardingScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: DecoratedBox(
//         decoration: const BoxDecoration(color: Colors.white),
//         child: SafeArea(
//           child: Stack(
//             children: <Widget>[
//               Align(
//                 alignment: Alignment.topRight,
//                 child: Padding(
//                   padding: const EdgeInsets.only(top: 6, right: 8),
//                   child: TextButton(
//                     onPressed: () => Get.offAllNamed('/login'),
//                     child: Text(
//                       'Skip',
//                       style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                         color: colorScheme.onSurfaceVariant,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 28),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: <Widget>[
//                       _OnboardingIcon(colorScheme: colorScheme),
//                       const SizedBox(height: 26),
//                       Text(
//                         'Learn Smarter',
//                         textAlign: TextAlign.center,
//                         style: Theme.of(context).textTheme.headlineMedium
//                             ?.copyWith(
//                               color: colorScheme.onSurface,
//                               fontWeight: FontWeight.w800,
//                             ),
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         'Transform any material into personalized\nlessons tailored to your learning style',
//                         textAlign: TextAlign.center,
//                         style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                           color: colorScheme.onSurfaceVariant,
//                           height: 1.4,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const Align(
//                 alignment: Alignment.bottomCenter,
//                 child: Padding(
//                   padding: EdgeInsets.only(bottom: 106),
//                   child: _OnboardingIndicator(activeIndex: 0, count: 3),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: const _PillBottomNavBar(),
//     );
//   }
// }
//
// class _OnboardingIcon extends StatelessWidget {
//   const _OnboardingIcon({required this.colorScheme});
//
//   final ColorScheme colorScheme;
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 92,
//       height: 92,
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//           color: const Color(0xFF0EA5A4),
//           borderRadius: BorderRadius.circular(22),
//         ),
//         child: Center(
//           child: Icon(Icons.psychology_rounded, size: 46, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }
//
// class _OnboardingIndicator extends StatelessWidget {
//   const _OnboardingIndicator({required this.activeIndex, required this.count});
//
//   final int activeIndex;
//   final int count;
//
//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: List<Widget>.generate(count, (int index) {
//         final bool isActive = index == activeIndex;
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 5),
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             width: isActive ? 28 : 6,
//             height: 6,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(99),
//               color: colorScheme.primary.withValues(
//                 alpha: isActive ? 0.95 : 0.30,
//               ),
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }
//
// class _PillBottomNavBar extends StatefulWidget {
//   const _PillBottomNavBar();
//
//   @override
//   State<_PillBottomNavBar> createState() => _PillBottomNavBarState();
// }
//
// class _PillBottomNavBarState extends State<_PillBottomNavBar> {
//   int _selected = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;
//
//     const defaultColor = Color(0xFFB7C6C6);
//     const teal = Color(0xFF0EA5A4);
//
//     Widget _navItem({
//       required int index,
//       required IconData icon,
//       required String label,
//     }) {
//       final active = _selected == index;
//       return GestureDetector(
//         onTap: () {
//           setState(() => _selected = index);
//           if (index == 0) {
//             // Home should open the main dashboard
//             Get.offAllNamed('/home');
//           }
//         },
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               height: 36,
//               width: 36,
//               decoration: BoxDecoration(
//                 color: active ? teal.withOpacity(0.12) : Colors.transparent,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(icon, size: 18, color: active ? teal : defaultColor),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 10,
//                 fontWeight: active ? FontWeight.w700 : FontWeight.w600,
//                 color: active ? const Color(0xFF1A2332) : defaultColor,
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return SafeArea(
//       top: false,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
//         child: Container(
//           decoration: BoxDecoration(
//             color: colorScheme.surface,
//             borderRadius: BorderRadius.circular(22),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _navItem(index: 0, icon: Icons.home, label: 'Home'),
//               _navItem(index: 1, icon: Icons.menu_book, label: 'Lessons'),
//               _navItem(index: 2, icon: Icons.quiz, label: 'Quizzes'),
//               _navItem(index: 3, icon: Icons.person, label: 'Profile'),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

//===

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/app/themes/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _slides = [
    {
      "title": "Learn Smarter",
      "subtitle":
          "Transform any material into personalized\nlessons tailored to your learning style",
    },
    {
      "title": "Track Progress",
      "subtitle":
          "Monitor your learning and see your improvement\nwith interactive dashboards",
    },
    {
      "title": "Achieve Goals",
      "subtitle":
          "Set your learning goals and reach them\nstep by step with guided lessons",
    },
  ];

  void _goToLogin() {
    Get.offAllNamed('/login');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primaryDark = Color.lerp(AppTheme.primaryColor, Colors.black, 0.18)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (context, index) {
                final slide = _slides[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _OnboardingIcon(
                        colorScheme: colorScheme,
                        primary: primaryDark,
                      ),
                      const SizedBox(height: 26),
                      Text(
                        slide["title"]!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: primaryDark,
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        slide["subtitle"]!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: primaryDark.withOpacity(0.62),
                          height: 1.3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 6, right: 8),
                child: TextButton(
                  onPressed: _goToLogin,
                  child: Text(
                    'Skip',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: primaryDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            // Page indicators (moved up a bit by increasing bottom padding)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: 100,
                ), // Increased bottom padding to move indicators up
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_slides.length, (index) {
                    final isActive = index == _currentIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: isActive ? 28 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        color: primaryDark.withOpacity(isActive ? 0.95 : 0.30),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Get Started button on last slide (increased distance from indicators)
            if (_currentIndex == _slides.length - 1)
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 32,
                    left: 28,
                    right: 28,
                  ), // Increased bottom padding for more height from indicators
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _goToLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryDark,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingIcon extends StatelessWidget {
  const _OnboardingIcon({required this.colorScheme, required this.primary});

  final ColorScheme colorScheme;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92,
      height: 92,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: primary,
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Center(
          child: Icon(Icons.psychology_rounded, size: 46, color: Colors.white),
        ),
      ),
    );
  }
}
