import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class InputSection extends StatefulWidget {
  final TextEditingController controller;

  const InputSection({super.key, required this.controller});

  @override
  State<InputSection> createState() => _InputSectionState();
}

class _InputSectionState extends State<InputSection> {
  bool _isLoading = false;

  void _generateQuiz() async {
    final topic = widget.controller.text.trim();
    if (topic.isEmpty) return;

    setState(() => _isLoading = true);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Generating quiz for: $topic")),
    );

    // Simulate backend loading
    await Future.delayed(const Duration(seconds: 3));

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left-aligned label
        Container(
          constraints: const BoxConstraints(maxWidth: 600),
          alignment: Alignment.centerLeft,
          child: const Text(
            "What do you want to learn?",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            textAlign: TextAlign.left,
          ),
        ),
        const SizedBox(height: 16),

        // Input field with hint and optional Lottie animation
        Stack(
          alignment: Alignment.centerRight,
          children: [
            Container(
              constraints: const BoxConstraints(maxWidth: 600),
              child: TextField(
                controller: widget.controller,
                decoration: InputDecoration(
                  hintText:
                      "e.g., I want to learn about Python Object-Oriented Programming...",
                  hintStyle: TextStyle(
                    color: Colors.grey.withValues(alpha: 0.8),
                    fontSize: 14.5,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF4F4F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 26,
                  ),
                ),
              ),
            ),
            if (_isLoading)
              Positioned(
                right: 16,
                child: Lottie.asset(
                  'assets/animations/quiz_loading.json',
                  width: 48,
                  height: 48,
                  repeat: true,
                ),
              ),
          ],
        ),

        const SizedBox(height: 24),

        // Generate Quiz button
        SizedBox(
          width: 600,
          height: 52,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[700],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 2,
            ),
            onPressed: _generateQuiz,
            icon: const Icon(Icons.auto_awesome, color: Colors.white),
            label: const Text(
              "Generate Quiz",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
