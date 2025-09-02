import 'package:flutter/material.dart';
import 'api_service.dart';

class QuizHomepage extends StatefulWidget {
  final int quizId;
  const QuizHomepage({super.key, required this.quizId});

  @override
  State<QuizHomepage> createState() => _QuizHomepageState();
}

class _QuizHomepageState extends State<QuizHomepage> {
  bool loading = true;
  String? error;
  List<dynamic> questions = [];
  Map<int, String> answers = {}; // questionId -> selected option
  int score = 0;
  bool completed = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      final qs = await Api_Service.getQuestions(widget.quizId);
      setState(() {
        questions = qs;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  void _submit() async {
    int correct = 0;
    for (final q in questions) {
      final selected = answers[q['id']];
      if (selected != null && selected == q['correct_option']) {
        correct++;
      }
    }
    setState(() {
      score = correct;
      completed = true;
    });

    // save result to backend
    await Api_Service.saveResult(
      widget.quizId,
      "Student", // replace with logged-in student name if needed
      correct,
      questions.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (error != null)
      return Scaffold(body: Center(child: Text('Error: $error')));

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(225, 0, 6, 73),
        title: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            ),
            Image.asset('assets/images/VC_icon.png', height: 40, width: 40),
            const SizedBox(width: 10),
            const Text(
              'VCS Portal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: completed
          ? Stack(children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/images/vc_drone_view.png"),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        const Color.fromARGB(255, 0, 0, 0).withOpacity(0.50),
                        BlendMode.darken,
                      )),
                ),
              ),
              SafeArea(
                child: Center(
                  child: Text(
                    "You got $score / ${questions.length} correct!",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ])
          : Stack(children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("assets/images/vc_drone_view.png"),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        const Color.fromARGB(255, 0, 0, 0).withOpacity(0.50),
                        BlendMode.darken,
                      )),
                ),
              ),
              SafeArea(
                child: ListView.builder(
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final q = questions[index];
                    return Card(
                      margin: const EdgeInsets.fromLTRB(16, 120, 16, 16),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Q${index + 1}: ${q['question']}",
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 10),
                            for (var opt in ['A', 'B', 'C', 'D'])
                              RadioListTile<String>(
                                title: Text(q['option_${opt.toLowerCase()}']),
                                value: opt,
                                groupValue: answers[q['id']],
                                onChanged: (val) {
                                  setState(() {
                                    answers[q['id']] = val!;
                                  });
                                },
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 20,
                left: 80,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 65, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 0, 6, 75).withOpacity(0.8),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/quizes.png',
                        height: 30,
                        width: 30,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Quizes',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ]),
      floatingActionButton: completed
          ? null
          : FloatingActionButton.extended(
              onPressed: _submit,
              icon: const Icon(Icons.check),
              label: const Text("Submit"),
            ),
    );
  }
}
