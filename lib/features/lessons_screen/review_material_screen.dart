import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/app/themes/app_theme.dart';
import 'package:study_more/features/lessons_screen/learning_style_screen.dart';

class ReviewMaterialScreen extends StatefulWidget {
  final String? initialText;

  const ReviewMaterialScreen({super.key, this.initialText});

  @override
  State<ReviewMaterialScreen> createState() => _ReviewMaterialScreenState();
}

class _ReviewMaterialScreenState extends State<ReviewMaterialScreen> {
  late TextEditingController _textController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _toggleEditMode() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  @override
  Widget build(BuildContext context) {
    final content = _textController.text.trim();
    final wordCount = content.isEmpty
        ? 0
        : content.split(RegExp(r'\s+')).length;

    // Colors for active/inactive state
    final activeColor = AppTheme.primaryColor;
    final normalColor = const Color(0xFF64748B);
    final bgActive = const Color(0xFFE6F7F7); // হালকা teal selected bg
    final bgNormal = Colors.transparent;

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
            Text(
              'Review Material',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A2332),
              ),
            ),
            Text(
              'Make sure everything looks correct',
              style: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
            ),
            SizedBox(height: 2),
          ],
        ),
        centerTitle: false,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info banner
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF0FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: const Color(0xFF4F7CFF),
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "You're in control — edit anything before we create your lesson.",
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF4F7CFF),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Material card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE8EEF4)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header with Edit button
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Your Study Material',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1A2332),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$wordCount ${wordCount == 1 ? "word" : "words"}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: _isEditing ? bgActive : bgNormal,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextButton.icon(
                              onPressed: _toggleEditMode,
                              icon: Icon(
                                Icons.edit_rounded,
                                size: 18,
                                color: _isEditing ? activeColor : normalColor,
                              ),
                              label: Text(
                                'Edit',
                                style: TextStyle(
                                  color: _isEditing ? activeColor : normalColor,
                                  fontWeight: _isEditing
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Divider(height: 1, color: Color(0xFFF1F5F9)),

                    // Content area
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: _isEditing
                          ? TextField(
                              controller: _textController,
                              maxLines: 12,
                              minLines: 6,
                              autofocus: true,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Colors.grey[400]!,
                                    width: 1.2,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Colors.grey[400]!,
                                    width: 1.2,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.white10,
                                    width: 2,
                                  ),
                                ),
                                hintText: 'Edit your material here...',
                                hintStyle: const TextStyle(
                                  color: Color(0xFFCBD5E1),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                              ),
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF1A2332),
                                height: 1.5,
                              ),
                            )
                          : SelectableText(
                              content.isEmpty ? 'No content provided' : content,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF1A2332),
                                height: 1.5,
                              ),
                            ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Looks Good button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.to(() => const LearningStyleScreen());
                    Get.snackbar('Success', 'Generating your lesson...');
                    // TODO: Call API / generate lesson / next screen
                  },
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  label: const Text(
                    'Looks Good',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F7CFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
