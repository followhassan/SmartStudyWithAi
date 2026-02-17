import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/app/themes/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Get.offNamed('/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primaryDark = Color.lerp(AppTheme.primaryColor, Colors.black, 0.18)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: DecoratedBox(
        decoration: const BoxDecoration(color: Colors.white),
        child: SafeArea(
          child: Stack(
            children: <Widget>[
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _LogoMark(colorScheme: colorScheme, primary: primaryDark),
                    const SizedBox(height: 20),
                    Text(
                      'Studymora',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: primaryDark,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Learn smarter, not harder',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              // const Align(
              //   alignment: Alignment.bottomCenter,
              //   child: Padding(
              //     padding: EdgeInsets.only(bottom: 28),
              //     child: _PageIndicator(activeIndex: 1, count: 3),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark({required this.colorScheme, required this.primary});

  final ColorScheme colorScheme;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92,
      height: 92,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Center(
              child: Icon(
                Icons.menu_book_rounded,
                size: 46,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: -8,
            right: -8,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 18,
              color: Color(0xFFFFC107).withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}

// class _PageIndicator extends StatelessWidget {
//   const _PageIndicator({required this.activeIndex, required this.count});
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
//
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 4),
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 200),
//             width: 10,
//             height: 10,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: colorScheme.primary.withValues(
//                 alpha: isActive ? 0.85 : 0.25,
//               ),
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }
