import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/features/lessons_screen/creating_lesson_screen.dart';
import 'package:study_more/features/lessons_screen/study_material_overview.dart';
import 'package:study_more/app/themes/app_theme.dart';

enum LearningStyle { simple, standard }

class LearningStyleScreen extends StatefulWidget {
  const LearningStyleScreen({super.key});

  @override
  State<LearningStyleScreen> createState() => _LearningStyleScreenState();
}

class _LearningStyleScreenState extends State<LearningStyleScreen> {
  LearningStyle? _selectedStyle;

  bool get _canContinue => _selectedStyle != null;

  @override
  Widget build(BuildContext context) {
    final activeColor = AppTheme.primaryColor;
    final primaryBlue = const Color(0xFF4F7CFF);
    final textPrimary = const Color(0xFF1A2332);
    final textSecondary = const Color(0xFF64748B);
    final textMuted = const Color(0xFF94A3B8);
    final borderLight = const Color(0xFFE8EEF4);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 50,
        toolbarHeight: 40,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0, bottom: 2),
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE8EEF4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: Color(0xFF1A2332),
                size: 20,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Learning Style',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A2332),
              ),
            ),
            Text(
              'How would you like to learn?',
              style: TextStyle(fontSize: 13, color: textMuted),
            ),
            const SizedBox(height: 2),
          ],
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              Text(
                'Choose the style that fits your comfort level',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),

              // Simple Mode Card
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStyle = LearningStyle.simple;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _selectedStyle == LearningStyle.simple
                          ? primaryBlue
                          : borderLight,
                      width: 2,
                    ),
                    boxShadow: _selectedStyle == LearningStyle.simple
                        ? [
                            BoxShadow(
                              color: primaryBlue.withOpacity(0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFFBEB),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.lightbulb_outline_rounded,
                                    color: Color(0xFFF59E0B),
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                const Text(
                                  'Simple Mode',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1A2332),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: _selectedStyle == LearningStyle.simple
                                      ? primaryBlue
                                      : const Color(0xFFCBD5E1),
                                  width: 2,
                                ),
                                color: _selectedStyle == LearningStyle.simple
                                    ? primaryBlue
                                    : null,
                              ),
                              child: _selectedStyle == LearningStyle.simple
                                  ? const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildFeatureItem('Plain, everyday language'),
                        _buildFeatureItem('Real-world analogies'),
                        _buildFeatureItem('Step-by-step breakdown'),
                        _buildFeatureItem('Great for beginners'),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Standard Mode Card
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStyle = LearningStyle.standard;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _selectedStyle == LearningStyle.standard
                          ? primaryBlue
                          : borderLight,
                      width: 2,
                    ),
                    boxShadow: _selectedStyle == LearningStyle.standard
                        ? [
                            BoxShadow(
                              color: primaryBlue.withOpacity(0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEBF0FF),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.school_rounded,
                                    color: Color(0xFF4F7CFF),
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                const Text(
                                  'Standard Mode',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1A2332),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color:
                                      _selectedStyle == LearningStyle.standard
                                      ? primaryBlue
                                      : const Color(0xFFCBD5E1),
                                  width: 2,
                                ),
                                color: _selectedStyle == LearningStyle.standard
                                    ? primaryBlue
                                    : null,
                              ),
                              child: _selectedStyle == LearningStyle.standard
                                  ? const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildFeatureItem('Detailed coverage'),
                        _buildFeatureItem('Technical accuracy'),
                        _buildFeatureItem('Thorough explanations'),
                        _buildFeatureItem('Best for exam prep'),
                      ],
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _canContinue
                      ? () {
                          Get.to(
                            () => CreatingLessonScreen(
                              mode: _selectedStyle == LearningStyle.simple
                                  ? 'simple mode'
                                  : 'standard mode',
                            ),
                          );

                          // Simulate loading → go to overview after 3–5 seconds
                          Future.delayed(const Duration(seconds: 4), () {
                            if (mounted) {
                              Get.off(
                                () => StudyMaterialOverview(
                                  mode: _selectedStyle == LearningStyle.simple
                                      ? 'simple mode'
                                      : 'standard mode',
                                ),
                              );
                            }
                          });
                        }
                      : null,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    disabledBackgroundColor: const Color(0xFFCBD5E1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: _canContinue ? 8 : 0,
                    shadowColor: primaryBlue.withOpacity(0.4),
                  ),
                  child: Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _canContinue ? Colors.white : Colors.white70,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      // Optional: bottom navigation like in HTML (you can remove or keep)
      // bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: const Color(0xFFCBD5E1),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
            ),
          ),
        ],
      ),
    );
  }

  // Uncomment if you want the bottom navigation bar like in the HTML
  /*
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_rounded, 'Home', isActive: true),
          _navItem(Icons.book_rounded, 'Lessons'),
          _navItem(Icons.psychology_rounded, 'Quizzes'),
          _navItem(Icons.person_rounded, 'Profile'),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, {bool isActive = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFF1A2332) : const Color(0xFF94A3B8),
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: isActive ? const Color(0xFF1A2332) : const Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
  */
}
