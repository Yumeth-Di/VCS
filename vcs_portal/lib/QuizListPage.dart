import 'package:flutter/material.dart';
import 'api_service.dart';
import 'Quiz Teachers Homepage.dart';

class QuizListPage extends StatefulWidget {
  const QuizListPage({super.key});

  @override
  State<QuizListPage> createState() => _QuizListPageState();
}

class _QuizListPageState extends State<QuizListPage> {
  bool loading = true;
  String? error;
  List<dynamic> quizzes = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final list = await Api_Service.getQuizzes();
      setState(() {
        quizzes = list;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  Future<void> _deleteQuiz(int index) async {
    final quizId = quizzes[index]['id'];
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete Quiz'),
        content: Text('Are you sure you want to delete this quiz?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirmed == true) {
      final success =
          await ApiService('http://54.255.184.83:5000').deleteQuiz(quizId);
      if (success) {
        setState(() {
          quizzes.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Quiz deleted successfully')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete quiz')),
        );
      }
    }
  }

  Future<void> _createQuiz() async {
    final titleController = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Create New Quiz"),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(labelText: "Quiz Title"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Create")),
        ],
      ),
    );
    if (ok == true) {
      final quiz = await Api_Service.createQuiz(titleController.text);
      setState(() => quizzes.insert(0, quiz));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (error != null)
      return Scaffold(body: Center(child: Text("Error: $error")));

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
        floatingActionButton: FloatingActionButton(
          onPressed: _createQuiz,
          child: const Icon(Icons.add),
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
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.80), // background color
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: loading
                        ? Center(child: CircularProgressIndicator())
                        : quizzes.isEmpty
                            ? Center(child: Text('No quizzes available'))
                            : ListView.builder(
                                itemCount: quizzes.length,
                                itemBuilder: (context, index) {
                                  final quiz = quizzes[index];

                                  final createdAtRaw = quiz['created_at'];
                                  String createdAtText;

                                  if (createdAtRaw == null) {
                                    createdAtText = 'Unknown';
                                  } else {
                                    try {
                                      if (createdAtRaw is String) {
                                        createdAtText = createdAtRaw;
                                      } else {
                                        createdAtText = createdAtRaw.toString();
                                      }
                                    } catch (_) {
                                      createdAtText = createdAtRaw.toString();
                                    }
                                  }

                                  return Card(
                                    margin: EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    child: ListTile(
                                      title: Text(
                                        quiz['title'] ?? 'Untitled Quiz',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      subtitle: Text(
                                        'Created: $createdAtText',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: Icon(
                                              Icons.edit,
                                              color:
                                                  Color.fromARGB(255, 0, 6, 75),
                                            ),
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      QuizTeachersHomepage(
                                                          quizId: quiz['id']),
                                                ),
                                              );
                                            },
                                          ),
                                          SizedBox(
                                            width: 8,
                                          ),
                                          IconButton(
                                            icon: Icon(Icons.delete,
                                                color: Colors.red),
                                            onPressed: () => _deleteQuiz(index),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                  ))),
          Positioned(
            top: 20,
            left: 80,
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
        ]));
  }
}
