import 'package:flutter/material.dart';
import 'api_service.dart';
import 'answer_question_screen.dart';

class TeacherQAScreen extends StatefulWidget {
  final int teacherId;
  const TeacherQAScreen({super.key, required this.teacherId});

  @override
  State<TeacherQAScreen> createState() => _TeacherQAScreenState();
}

class _TeacherQAScreenState extends State<TeacherQAScreen> {
  List<Map<String, dynamic>> _questions = [];

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      final qs = await Api_Service.getTeacherQuestions(widget.teacherId);
      setState(() => _questions = qs);
    } catch (e) {
      print("Error loading teacher questions: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color.fromARGB(225, 0, 6, 73),
          title: Row(children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
            Image.asset(
              'assets/images/VC_icon.png',
              height: 40.0,
              width: 40.0,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              'VCS Portal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ]),
        ),
        body: Stack(children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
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
            child: _questions.isEmpty
                ? const Center(child: Text("No questions assigned"))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
                    itemCount: _questions.length,
                    itemBuilder: (ctx, i) {
                      final q = _questions[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        child: ListTile(
                          title: Text(q['content']),
                          subtitle: Text("From: ${q['student_name']}"),
                          trailing: q['status'] == "answered"
                              ? const Icon(Icons.check_circle,
                                  color: Colors.green)
                              : IconButton(
                                  icon: const Icon(Icons.edit),
                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => AnswerQuestionScreen(
                                          teacherId: widget.teacherId,
                                          question: q,
                                        ),
                                      ),
                                    );
                                    _loadQuestions();
                                  },
                                ),
                        ),
                      );
                    },
                  ),
          ),
          Positioned(
            top: 20,
            left: 45,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 65, vertical: 16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 0, 6, 75).withOpacity(0.8),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/questions.png',
                    height: 30,
                    width: 30,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Questions',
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
        ]));
  }
}
