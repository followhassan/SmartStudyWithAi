import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_more/features/quizzes_screen/quizzes_screen.dart';
import 'package:study_more/app/themes/app_theme.dart';

class StudyMaterialOverview extends StatefulWidget {
  final String mode; // "simple mode" or "standard mode"

  const StudyMaterialOverview({super.key, required this.mode});

  @override
  State<StudyMaterialOverview> createState() => _StudyMaterialOverviewState();
}

class _StudyMaterialOverviewState extends State<StudyMaterialOverview>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  final List<Map<String, dynamic>> _sections = [
    {
      'number': '1',
      'title': 'Introduction to Digital Signal Processing',
      'content':
          'Digital Signal Processing (DSP) involves the representation of signals in a digital format and the subsequent manipulation of these signals using mathematical algorithms. Unlike analog signals, which are continuous, digital signals consist of discrete values, allowing for more precise processing and analysis. The transition from analog to digital has transformed many industries, enabling technologies such as digital communications, audio and video recording, and more.\n\nOne of the primary advantages of DSP is the ability to perform complex operations on signals with high accuracy. This includes filtering, sampling, and data compression, which are critical for enhancing the quality of signals. The field employs various techniques and tools, including algorithms based on Fast Fourier Transform (FFT) and Adaptive Filtering, to achieve desired outcomes.',
    },
    {
      'number': '2',
      'title': 'Key Components of DSP Systems',
      'content':
          'A typical DSP system consists of several key components—signal acquisition, processing, and output. Signal acquisition involves converting an analog signal into a digital format through a process called sampling. This is done using an Analog-to-Digital Converter (ADC), which quantizes the signal and enables it to be processed by digital systems.\n\nAfter acquisition, the digital signal is processed using algorithms designed to extract useful information, filter out noise, or enhance the signal. This stage might include operations such as convolution, which combines two signals, or modulation, which varies a signal in accordance with another signal. The final component of a DSP system is the output stage, where the processed signal can be converted back to analog form using a Digital-to-Analog Converter (DAC) if necessary.',
    },
    {
      'number': '3',
      'title': 'Applications of Digital Signal Processing',
      'content':
          'DSP has a wide range of applications across various industries. In telecommunications, DSP algorithms are used for data encoding, error correction, and signal compression, allowing for efficient transmission of data over networks. For instance, codecs in audio and video streaming rely heavily on DSP to reduce file size while maintaining quality.\n\nIn the field of audio processing, DSP is applied to enhance sound quality through equalization, noise suppression, and effects like reverb. Additionally, image processing techniques, such as edge detection and image enhancement, also utilize DSP principles to improve visual quality and information extraction. These applications highlight the versatility and importance of DSP in modern technology.',
    },
    {
      'number': '4',
      'title': 'Fundamental DSP Concepts',
      'content':
          'Understanding DSP involves certain fundamental concepts that form the backbone of the discipline. One such concept is the Nyquist-Shannon sampling theorem, which states that to accurately reconstruct a continuous signal, it must be sampled at least twice the maximum frequency present in the signal. This principle is crucial for avoiding aliasing, a phenomenon that distorts signals when undersampling occurs.\n\nAnother critical concept is filtering, which allows selective manipulation of signal frequencies. There are various types of filters—low-pass, high-pass, band-pass, and notch filters—each serving unique purposes in either attenuating or amplifying certain frequency bands within a signal. Mastering these concepts is essential for anyone seeking to work in DSP.',
    },
  ];

  final List<Map<String, String>> _keyConcepts = [
    {
      'title': 'Digital Signal Processing (DSP)',
      'desc':
          'The manipulation of signals in digital form using various algorithms and techniques to improve accuracy and efficiency.',
    },
    {
      'title': 'Sampling',
      'desc':
          'The process of converting an analog signal into a digital signal by taking discrete values at specific intervals.',
    },
    {
      'title': 'Analog-to-Digital Converter (ADC)',
      'desc':
          'A device that converts an analog signal into a digital signal for processing.',
    },
    {
      'title': 'Fast Fourier Transform (FFT)',
      'desc':
          'An algorithm to compute the discrete Fourier transform (DFT) of a signal, allowing for efficient frequency analysis.',
    },
    {
      'title': 'Filtering',
      'desc':
          'The process of selectively removing or enhancing certain frequency components from a signal.',
    },
    {
      'title': 'Nyquist-Shannon Theorem',
      'desc':
          'A principle that states a signal can be accurately reconstructed if sampled at a rate greater than twice its maximum frequency.',
    },
    {
      'title': 'Digital-to-Analog Converter (DAC)',
      'desc': 'A device that converts a digital signal back to an analog form.',
    },
    {
      'title': 'Convolution',
      'desc':
          'A mathematical operation used in signal processing to combine two signals.',
    },
  ];

  final List<String> _quickRecap = [
    'DSP focuses on digital manipulation of signals for various applications.',
    'Sampling is crucial for converting analog signals into digital formats.',
    'Key components of DSP systems include ADC, processing algorithms, and DAC.',
    'Understanding filtering is vital for modifying signal frequencies effectively.',
    'The Nyquist-Shannon theorem helps prevent aliasing during signal sampling.',
    'DSP has extensive applications in telecommunications, audio, and image processing.',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    // Build a sequence of intervals that fit inside [0.0, 1.0].
    final int count =
        1 +
        _sections.length +
        1 +
        1 +
        1; // big picture + sections + key + recap + button
    const double itemDuration = 0.7;
    final double step = count > 1 ? (1.0 - itemDuration) / (count - 1) : 0.0;

    _animations = List<Animation<double>>.generate(count, (i) {
      final double begin = (step * i).clamp(0.0, 1.0) as double;
      final double rawEnd = begin + itemDuration;
      final double end = (rawEnd.clamp(0.0, 1.0)) as double;
      // Ensure begin < end for Interval (protect against degenerate cases).
      final double intervalEnd = end > begin ? end : (begin + 0.0001);

      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(begin, intervalEnd, curve: Curves.easeOutCubic),
        ),
      );
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final blue = AppTheme.primaryColor;
    final border = const Color(0xFFE8EEF4);
    final textPrimary = const Color(0xFF1A2332);
    final textMuted = const Color(0xFF94A3B8);
    final textSecondary = const Color(0xFF64748B);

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
              'Study Material Overview',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
            Text(
              widget.mode.toLowerCase(),
              style: TextStyle(fontSize: 12, color: textMuted),
            ),
            const SizedBox(height: 2),
          ],
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Action chips row
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildActionChip(Icons.volume_up_rounded, 'Listen'),
                const SizedBox(width: 8),
                _buildActionChip(Icons.download_rounded, 'Download'),
                const SizedBox(width: 8),
                _buildActionChip(Icons.question_answer_rounded, 'Ask'),
                const SizedBox(width: 8),
                _buildActionChip(Icons.refresh_rounded, 'Regenerate'),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                // Big Picture
                FadeTransition(
                  opacity: _animations[0],
                  child: _buildBigPictureCard(),
                ),
                const SizedBox(height: 20),

                // Sections
                ...List.generate(_sections.length, (i) {
                  return FadeTransition(
                    opacity: _animations[i + 1],
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildSectionCard(_sections[i]),
                    ),
                  );
                }),

                // Key Concepts
                FadeTransition(
                  opacity: _animations[_sections.length + 1],
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: _buildKeyConcepts(),
                  ),
                ),

                // Quick Recap
                FadeTransition(
                  opacity: _animations[_sections.length + 2],
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: _buildQuickRecap(),
                  ),
                ),

                // Bottom button
                FadeTransition(
                  opacity: _animations.last,
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.snackbar('Starting Quiz', 'Preparing questions...');
                        // TODO: Get.to(() => QuizSetupScreen(...));
                        Get.to(() => QuizzesScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue,
                        foregroundColor: Colors.white,
                        elevation: 6,
                        shadowColor: blue.withOpacity(0.35),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Check Your Understanding',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8EEF4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF64748B)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBigPictureCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.22),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.visibility_outlined,
                size: 16,
                color: Colors.white70,
              ),
              const SizedBox(width: 8),
              const Text(
                'THE BIG PICTURE',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'This lesson provides an overview of digital signal processing (DSP), a crucial area in engineering that focuses on the manipulation of signals to improve their efficiency and accuracy. DSP is widely utilized in various applications, such as audio processing, image enhancement, and telecommunications, making it a fundamental field for modern technology.',
            style: TextStyle(color: Colors.white, height: 1.45, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(Map<String, dynamic> section) {
    final blue = AppTheme.primaryColor;
    final border = const Color(0xFFE8EEF4);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: Color.lerp(AppTheme.primaryColor, Colors.white, 0.92),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    section['number'],
                    style: TextStyle(
                      color: blue,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  section['title'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A2332),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(left: 40),
            child: Text(
              section['content'],
              style: const TextStyle(
                fontSize: 14,
                height: 1.48,
                color: Color(0xFF475569),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyConcepts() {
    final yellow = const Color(0xFFF59E0B);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bookmark_border_rounded, size: 18, color: yellow),
              const SizedBox(width: 8),
              const Text(
                'KEY CONCEPTS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF92400E),
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._keyConcepts.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: yellow,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${item['title']} ',
                            style: const TextStyle(
                              color: Color(0xFF1A2332),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text: '— ${item['desc']}',
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 14,
                            ),
                          ),
                        ],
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

  Widget _buildQuickRecap() {
    final green = const Color(0xFF22C55E);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF86EFAC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.checklist_rounded, size: 18, color: green),
              const SizedBox(width: 8),
              const Text(
                'QUICK RECAP',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF166534),
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._quickRecap.map(
            (text) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.only(right: 12, top: 2),
                    decoration: BoxDecoration(
                      color: green.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        '✓',
                        style: TextStyle(
                          color: green,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.45,
                        color: Color(0xFF1A2332),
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
