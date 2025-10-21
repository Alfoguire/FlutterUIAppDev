class QuizService {
  Future<Map<String, dynamic>> fetchQuiz(String topic) async {
    // Placeholder until backend is ready
    await Future.delayed(const Duration(seconds: 1));
    return {
      "question": "What is the capital of France?",
      "choices": ["Berlin", "Paris", "Madrid", "Rome"],
      "answer": "Paris"
    };
  }
}
