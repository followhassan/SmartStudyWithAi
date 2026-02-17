import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/app/themes/app_theme.dart';
import 'package:study_more/features/lessons_screen/study_material_overview.dart';

class CreatingLessonScreen extends StatefulWidget {
  final String? mode;

  const CreatingLessonScreen({super.key, this.mode});

  @override
  State<CreatingLessonScreen> createState() => _CreatingLessonScreenState();
}

class _CreatingLessonScreenState extends State<CreatingLessonScreen> {
  int _currentStep = -1; // শুরুতে -1 রাখবো যাতে প্রথম step-এ যায়
  bool _isCompleted = false;

  final List<String> _loadingSteps = [
    'Reading your material...',
    'Understanding key concepts...',
    'Building your lesson...',
    'Adding clear explanations...',
    'Almost ready...',
  ];

  @override
  void initState() {
    super.initState();
    _runLoadingSequence();
  }

  Future<void> _runLoadingSequence() async {
    // প্রথম step থেকে শুরু
    for (int i = 0; i < _loadingSteps.length; i++) {
      if (!mounted) return;

      setState(() {
        _currentStep = i;
      });

      // প্রত্যেক step ৩ সেকেন্ড দেখাবে
      await Future.delayed(const Duration(seconds: 3));
    }

    // সব step শেষ হয়েছে
    if (mounted) {
      setState(() {
        _isCompleted = true;
      });

      // সব ডট নীল + Ready! দেখার জন্য ৪ সেকেন্ড অপেক্ষা
      await Future.delayed(const Duration(seconds: 4));

      // তারপর পরের স্ক্রিনে যাও
      if (mounted) {
        Get.off(
          () => StudyMaterialOverview(mode: widget.mode ?? 'standard mode'),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = _isCompleted;
    final String currentText = isCompleted
        ? 'Ready!'
        : (_currentStep >= 0 ? _loadingSteps[_currentStep] : '');

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFAFAFA), Color(0xFFF5F5F7), Color(0xFFF0F0F3)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon + loader/check
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Color.lerp(
                          AppTheme.primaryColor,
                          Colors.white,
                          0.92,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.book_outlined,
                        color: AppTheme.primaryColor,
                        size: 52,
                      ),
                    ),
                    Positioned(
                      top: -6,
                      right: -6,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: isCompleted
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 18,
                              )
                            : const Padding(
                                padding: EdgeInsets.all(5),
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                const Text(
                  'Creating Your Lesson',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A2332),
                  ),
                ),

                const SizedBox(height: 16),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                  child: Text(
                    currentText,
                    key: ValueKey<String>(currentText),
                    style: TextStyle(
                      fontSize: 15,
                      color: isCompleted
                          ? const Color(0xFF22C55E)
                          : const Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    bool isActive = isCompleted || index <= _currentStep;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 1000),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: isActive ? 14 : 10,
                      height: isActive ? 14 : 10,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppTheme.primaryColor
                            : const Color(0xFFE2E8F0),
                        shape: BoxShape.circle,
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: AppTheme.primaryColor.withOpacity(0.5),
                                  blurRadius: 10,
                                  spreadRadius: 3,
                                ),
                              ]
                            : null,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
