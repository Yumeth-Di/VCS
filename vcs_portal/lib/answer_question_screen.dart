import 'package:flutter/material.dart';
import 'api_service.dart';

class AnswerQuestionScreen extends StatefulWidget {
  final int teacherId;
  final Map<String, dynamic> question;

  const AnswerQuestionScreen({
    super.key,
    required this.teacherId,
    required this.question,
  });

  @override
  State<AnswerQuestionScreen> createState() => _AnswerQuestionScreenState();
}

class _AnswerQuestionScreenState extends State<AnswerQuestionScreen> {
  final TextEditingController _answerController = TextEditingController();

  Future<void> _submit() async {
    if (_answerController.text.isEmpty) return;
    await Api_Service.submitAnswer(
      widget.question['id'], // question id
      widget.teacherId, // teacher answering
      _answerController.text,
    );
    Navigator.pop(context); // go back to teacher screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Answer Question")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Question:", style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(widget.question['content']),
            const SizedBox(height: 20),
            TextField(
              controller: _answerController,
              decoration: const InputDecoration(
                labelText: "Your answer",
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.send),
              label: const Text("Submit Answer"),
            ),
          ],
        ),
      ),
    );
  }
}
