import 'package:flutter/material.dart';
import '../widgets/input_section.dart';
import '../widgets/example_topics.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<String> exampleTopics = [
    "Object-Oriented Programming in Python",
    "Basic Algebra and Equations",
    "World History: Ancient Civilizations",
    "JavaScript Fundamentals"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome, size: 60, color: Colors.grey),
              const SizedBox(height: 16),
              const Text(
                "AI Quiz Generator",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Tell me what you want to learn, and I'll create a personalized quiz for you",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              InputSection(controller: _controller),
              const SizedBox(height: 32),
              ExampleTopics(
                topics: exampleTopics,
                onTopicSelected: (topic) {
                  setState(() {
                    _controller.text = topic;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
