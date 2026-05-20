import 'package:flutter/material.dart';

class Task2StylingText extends StatelessWidget {
  const Task2StylingText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Styled Text',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2D2D44),
        elevation: 0,
      ),
      backgroundColor: const Color(0xFF1A1A2E),
      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: const Color(0xFF2D2D44),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF6C63FF).withOpacity(0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Decorative top icon
              const Icon(
                Icons.format_quote,
                color: Color(0xFF6C63FF),
                size: 40,
              ),
              const SizedBox(height: 16),

              // Title
              const Text(
                'Words of Wisdom',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6C63FF),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),

              // Poem / Quote lines with different styles
              const Text(
                'In the middle of difficulty',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'lies OPPORTUNITY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  color: Color(0xFFFFD700),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.0,
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'Believe in yourself,',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF90CAF9),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 4),

              const Text(
                'and the world believes too.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF90CAF9),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 20),

              // Attribution
              const Text(
                '— Albert Einstein',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white54,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 0.8,
                ),
              ),

              const SizedBox(height: 24),

              // Decorative divider
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: const Color(0xFF6C63FF).withOpacity(0.3),
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.star,
                      color: const Color(0xFF6C63FF).withOpacity(0.5),
                      size: 14,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: const Color(0xFF6C63FF).withOpacity(0.3),
                      thickness: 1,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Style showcase labels
              const Text(
                'Text Styles Used',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white38,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: const [
                  _StyleChip(label: 'fontSize'),
                  _StyleChip(label: 'color'),
                  _StyleChip(label: 'fontWeight'),
                  _StyleChip(label: 'textAlign'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StyleChip extends StatelessWidget {
  final String label;
  const _StyleChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF6C63FF).withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF6C63FF).withOpacity(0.3),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFF6C63FF),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
