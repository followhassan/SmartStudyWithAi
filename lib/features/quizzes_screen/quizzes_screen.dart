// quizzes_screen.dart
import 'package:flutter/material.dart';


class QuizzesScreen extends StatefulWidget {
  const QuizzesScreen({super.key});

  @override
  State<QuizzesScreen> createState() => _QuizzesScreenState();
}

class _QuizzesScreenState extends State<QuizzesScreen> {
  int selectedConcepts = 15;

  final List<int> conceptOptions = [5, 10, 15, 20, 25];

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF4F7CFF);
    final tealColor = const Color(0xFF0EA5A4);
    final bgLight = const Color(0xFFEBF0FF);
    final textGrey = const Color(0xFF64748B);
    final textDark = const Color(0xFF1A2332);
    final borderLight = const Color(0xFFE8EEF4);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  // IconButton(
                  //   onPressed: () => Navigator.pop(context),
                  //   icon: const Icon(Icons.arrow_back_rounded),
                  //   style: IconButton.styleFrom(
                  //     backgroundColor: Colors.white,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(12),
                  //       side: BorderSide(color: borderLight),
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Knowledge Test',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: textDark,
                        ),
                      ),
                      Text(
                        'Choose how many concepts to test',
                        style: TextStyle(
                          fontSize: 14,
                          color: textGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Brain icon + description
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: bgLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.psychology_rounded, // brain এর কাছাকাছি
                        size: 48,
                        color: Color(0xFF4F7CFF),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "We'll generate questions based on your lesson to help reinforce what you've learned.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: textGrey,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Grid of concept buttons
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: conceptOptions.length,
                      itemBuilder: (context, index) {
                        final count = conceptOptions[index];
                        final isSelected = count == selectedConcepts;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedConcepts = count;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? bgLight : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected ? primaryColor : borderLight,
                                width: 2,
                              ),
                              boxShadow: isSelected
                                  ? [
                                BoxShadow(
                                  color: primaryColor.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                                  : null,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '$count',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? primaryColor : textGrey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'concepts',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isSelected
                                        ? primaryColor
                                        : textGrey.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Start Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Start quiz logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Starting test with $selectedConcepts concepts')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 8,
                  shadowColor: primaryColor.withOpacity(0.4),
                ),
                child: const Text(
                  'Start Knowledge Test',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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