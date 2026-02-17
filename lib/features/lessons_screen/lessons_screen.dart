import 'dart:io';
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart'; // GetX for navigation & snackbar
import 'package:study_more/app/themes/app_theme.dart';

import 'review_material_screen.dart'; // Import the next screen

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  int _selectedOption = 0;

  final TextEditingController _textController = TextEditingController();
  int _wordCount = 0;

  String? _selectedImagePath;

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      final text = _textController.text.trim();
      setState(() {
        _wordCount = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
      });
    });
  }

  Future<bool> _requestImagePermissions() async {
    final statuses = await [Permission.camera, Permission.photos].request();

    if (statuses[Permission.camera]!.isDenied ||
        statuses[Permission.photos]!.isDenied) {
      await openAppSettings();
      return false;
    }

    return statuses.values.every((status) => status.isGranted);
  }

  Future<void> _pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );
      if (result != null && result.files.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Document selected: ${result.files.single.name}'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Future<void> _showImagePickerOptions() async {
    final hasPermission = await _requestImagePermissions();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Camera / Gallery permission required')),
      );
      return;
    }

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take Photo'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    if (kIsWeb) {
      try {
        final result = await FilePicker.platform.pickFiles(
          type: FileType.image,
        );
        if (result != null) {
          setState(
            () => _selectedImagePath = result.files.single.path ?? 'web-image',
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Image selected: ${result.files.single.name}'),
            ),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Web error: $e')));
      }
      return;
    }

    final picker = ImagePicker();
    try {
      final XFile? file = await picker.pickImage(source: source);
      if (file != null) {
        setState(() => _selectedImagePath = file.path);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Image: ${file.name}')));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  void _handleContinue() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    // Navigate to Review screen with the entered text
    Get.to(() => ReviewMaterialScreen(initialText: text));
  }

  @override
  Widget build(BuildContext context) {
    final isTextMode = _selectedOption == 0;
    final hasContent = _textController.text.trim().isNotEmpty;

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
              'Add Material',
              style: TextStyle(
                color: Color(0xFF1A2332),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Choose how to add your study content',
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
            ),
            SizedBox(height: 2),
          ],
        ),
        centerTitle: false,
      ),
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -120,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildOptionCard(
                  0,
                  Icons.text_fields,
                  'Paste Text',
                  'Copy & paste your notes or study material',
                ),
                const SizedBox(height: 16),
                _buildOptionCard(
                  1,
                  Icons.picture_as_pdf_outlined,
                  'Upload PDF / DOCX',
                  'Upload a document from your device',
                ),
                const SizedBox(height: 16),
                _buildOptionCard(
                  2,
                  Icons.camera_alt_outlined,
                  'Photo of a Page',
                  'Take photo or choose from gallery',
                ),
                const SizedBox(height: 32),

                if (isTextMode) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.92),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        child: Column(
                          children: [
                            TextField(
                              controller: _textController,
                              maxLines: 12,
                              minLines: 6,
                              decoration: const InputDecoration(
                                hintText:
                                    'Paste or type your study material here...',
                                hintStyle: TextStyle(color: Color(0xFFCBD5E1)),
                                border: InputBorder.none,
                              ),
                              style: const TextStyle(
                                color: Color(0xFF1A2332),
                                fontSize: 15,
                                height: 1.5,
                              ),
                            ),
                            const Divider(color: Color(0xFFF1F5F9), height: 32),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '$_wordCount ${_wordCount == 1 ? "word" : "words"}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
        child: GestureDetector(
          onTap: isTextMode && hasContent ? _handleContinue : null,
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: (isTextMode && hasContent)
                    ? [
                        AppTheme.primaryColor,
                        AppTheme.primaryColor.withOpacity(0.85),
                      ]
                    : [const Color(0xFFCBD5E1), const Color(0xFF94A3B8)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: (isTextMode && hasContent)
                  ? [
                      BoxShadow(
                        color: AppTheme.primaryColor.withOpacity(0.30),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                'Continue',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard(
    int index,
    IconData icon,
    String title,
    String subtitle,
  ) {
    final isSelected = _selectedOption == index;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedOption = index);
        if (index == 1) _pickDocument();
        if (index == 2) _showImagePickerOptions();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.12),
                    AppTheme.primaryColor.withOpacity(0.08),
                  ],
                )
              : null,
          color: isSelected ? null : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0x330EA5A4),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryColor
                    : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : const Color(0xFF64748B),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? AppTheme.primaryColor
                          : const Color(0xFF1A2332),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }
}
