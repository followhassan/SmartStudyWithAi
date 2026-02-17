import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:study_more/app/themes/app_theme.dart';

class KnowledgeChecksScreen extends StatelessWidget {
  const KnowledgeChecksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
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
              border: Border.all(color: Color(0xFFE8EEF4)),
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
              'Knowledge Checks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A2332),
              ),
            ),
            Text(
              'Your quiz history',
              style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
            ),
            SizedBox(height: 2),
          ],
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // Quiz cards with grey border
              _buildQuizCard(
                title: 'Biology Quiz',
                questions: '10 questions',
                timeAgo: '2 hours ago',
                score: 85,
                isPassed: true,
              ),
              const SizedBox(height: 16),

              _buildQuizCard(
                title: 'History Quiz',
                questions: '15 questions',
                timeAgo: '1 day ago',
                score: 72,
                isPassed: true,
              ),
              const SizedBox(height: 16),

              _buildQuizCard(
                title: 'Math Quiz',
                questions: '20 questions',
                timeAgo: '2 days ago',
                score: 95,
                isPassed: true,
              ),
              const SizedBox(height: 16),

              _buildQuizCard(
                title: 'Physics Quiz',
                questions: '10 questions',
                timeAgo: '3 days ago',
                score: 58,
                isPassed: false,
              ),
              const SizedBox(height: 16),

              _buildQuizCard(
                title: 'Chemistry Quiz',
                questions: '12 questions',
                timeAgo: '4 days ago',
                score: 88,
                isPassed: true,
              ),

              const SizedBox(
                height: 40,
              ), // Bottom spacing without extra white area
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuizCard({
    required String title,
    required String questions,
    required String timeAgo,
    required int score,
    required bool isPassed,
  }) {
    final statusColor = isPassed
        ? AppTheme.primaryColor
        : const Color(0xFFEF4444);
    final statusText = isPassed ? 'Passed' : 'Failed';
    final icon = isPassed ? Icons.check_circle : Icons.cancel;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE8EEF4), width: 1.5), // Grey border
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isPassed
                            ? [
                                AppTheme.primaryColor,
                                AppTheme.primaryColor.withOpacity(0.85),
                              ]
                            : const [Color(0xFFEF4444), Color(0xFFDC2626)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.psychology,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A2332),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        questions,
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 12,
                            color: Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            timeAgo,
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 16, color: statusColor),
                      const SizedBox(width: 4),
                      Text(
                        '$score%',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    statusText,
                    style: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
