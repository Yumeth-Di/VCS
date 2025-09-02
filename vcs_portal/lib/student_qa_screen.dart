import 'package:flutter/material.dart';
import 'api_service.dart';

class StudentQAScreen extends StatefulWidget {
  final int studentId;
  const StudentQAScreen({super.key, required this.studentId});

  @override
  State<StudentQAScreen> createState() => _StudentQAScreenState();
}

class _StudentQAScreenState extends State<StudentQAScreen> {
  List<Map<String, dynamic>> _teachers = [];
  int? _selectedTeacherId;
  final TextEditingController _questionController = TextEditingController();
  List<Map<String, dynamic>> _questions = [];

  @override
  void initState() {
    super.initState();
    _loadTeachers();
    _loadQuestions();
  }

  Future<void> _loadTeachers() async {
    try {
      final teachers = await Api_Service.getTeachers();
      setState(() => _teachers = teachers);
    } catch (e) {
      print("Error loading teachers: $e");
    }
  }

  Future<void> _loadQuestions() async {
    try {
      final qs = await Api_Service.getStudentQuestions(widget.studentId);
      setState(() => _questions = qs);
    } catch (e) {
      print("Error loading student questions: $e");
    }
  }

  Future<void> _sendQuestion() async {
    if (_selectedTeacherId == null || _questionController.text.isEmpty) return;
    await Api_Service.submitQuestion(
      widget.studentId,
      _selectedTeacherId!,
      _questionController.text,
    );
    _questionController.clear();
    _loadQuestions();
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
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
              child: Column(
                children: [
                  Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 255, 255, 255),
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          canvasColor: Color.fromARGB(255, 255, 255, 255),
                        ),
                        child: DropdownButtonFormField<int>(
                          value: _selectedTeacherId,
                          decoration: const InputDecoration(
                              labelText: "Select Teacher",
                              labelStyle: TextStyle(
                                  color: Color.fromARGB(255, 0, 0, 0))),
                          items: _teachers.map((t) {
                            return DropdownMenuItem<int>(
                              value: t['teacher_id'],
                              child: Text(
                                t['teacher_name'],
                                style: TextStyle(
                                    color: const Color.fromARGB(255, 0, 0, 0)),
                              ),
                            );
                          }).toList(),
                          onChanged: (v) =>
                              setState(() => _selectedTeacherId = v),
                        ),
                      )),
                  SizedBox(
                    height: 15,
                  ),
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: TextField(
                      controller: _questionController,
                      decoration: const InputDecoration(
                        labelText: "Your question",
                        labelStyle:
                            TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  ElevatedButton(
                      onPressed: _sendQuestion, child: const Text("Send")),
                  const SizedBox(height: 16),
                  Expanded(
                    child: _questions.isEmpty
                        ? const Center(child: Text("No questions yet"))
                        : ListView.builder(
                            itemCount: _questions.length,
                            itemBuilder: (ctx, i) {
                              final q = _questions[i];
                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: ListTile(
                                  title: Text(q['content']),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Status: ${q['status']}"),
                                      if (q['answer'] != null)
                                        Text("Answer: ${q['answer']}"),
                                      if (q['teacher_name'] != null)
                                        Text("Teacher: ${q['teacher_name']}"),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  )
                ],
              ),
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
