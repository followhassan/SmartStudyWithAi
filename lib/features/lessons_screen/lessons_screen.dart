import 'package:flutter/material.dart';
import 'dart:ui';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF0EA5A4);
    const textPrimary = Color(0xFF1A2332);
    const textSecondary = Color(0xFF64748B);
    const textMuted = Color(0xFF94A3B8);
    const borderGrey = Color(0xFFD1D5DB);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        // leading: Padding(
        //   padding: const EdgeInsets.only(left: 8.0),
        //   child: Container(
        //     decoration: BoxDecoration(
        //       color: Colors.white,
        //       borderRadius: BorderRadius.circular(12),
        //       border: Border.all(color: borderGrey),
        //       boxShadow: [
        //         BoxShadow(
        //           color: Colors.black.withOpacity(0.04),
        //           blurRadius: 8,
        //           offset: const Offset(0, 2),
        //         ),
        //       ],
        //     ),
        //     child: IconButton(
        //       icon: const Icon(Icons.arrow_back_rounded, color: textPrimary),
        //       onPressed: () => Navigator.pop(context),
        //     ),
        //   ),
        // ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add Material',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
            Text(
              'Choose how to add your study content',
              style: TextStyle(
                fontSize: 13,
                color: textMuted,
              ),
            ),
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
              const SizedBox(height: 8),

              // Three option cards – border grey
              _buildOptionCard(
                icon: Icons.text_fields_rounded,
                title: 'Paste Text',
                subtitle: 'Copy & paste your notes or study material',
                bgColor: const Color(0xFFF9FAFB),
                iconColor: textSecondary,
                borderColor: borderGrey,
              ),
              const SizedBox(height: 16),

              _buildOptionCard(
                icon: Icons.description_rounded,
                title: 'Upload PDF / DOCX',
                subtitle: 'Upload a document from your device',
                bgColor: const Color(0xFFF9FAFB),
                iconColor: textSecondary,
                borderColor: borderGrey,
              ),
              const SizedBox(height: 16),

              _buildOptionCard(
                icon: Icons.camera_alt_rounded,
                title: 'Photo of a Page',
                subtitle: 'Snap a picture of your textbook or notes',
                bgColor: const Color(0xFFF9FAFB),
                iconColor: textSecondary,
                borderColor: borderGrey,
              ),

              const Spacer(),

              // Continue button – disabled gray
              Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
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
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color bgColor,
    required Color iconColor,
    required Color borderColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // TODO: Paste → TextField dialog
            // Upload → file_picker
            // Photo → image_picker (camera)
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: iconColor, size: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A2332),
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
        ),
      ),
    );
  }
}