import 'package:flutter/material.dart';
import 'api_service.dart';

class TeacherAnnPage extends StatefulWidget {
  const TeacherAnnPage({super.key});

  @override
  State<TeacherAnnPage> createState() => _TeacherPageState();
}

class _TeacherPageState extends State<TeacherAnnPage> {
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  String? selectedClass;
  int? selectedTeacherId;
  List<String> classes = [];
  List<Map<String, dynamic>> teachers = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    try {
      final fetchedClasses = await Api_Service.getClass();
      final fetchedTeachers = await Api_Service.getTeachers();
      setState(() {
        classes = [...fetchedClasses, "All"];
        teachers = fetchedTeachers;
        if (classes.isNotEmpty) selectedClass = classes.first;
        if (teachers.isNotEmpty)
          selectedTeacherId = teachers.first["teacher_id"];
      });
    } catch (e) {
      debugPrint("Error loading data: $e");
    }
  }

  void _submit() async {
    if (_titleController.text.isEmpty ||
        _messageController.text.isEmpty ||
        selectedClass == null ||
        selectedTeacherId == null) return;

    await Api_Service.createAnnouncement(
      title: _titleController.text,
      message: _messageController.text,
      className: selectedClass!,
      teacherId: selectedTeacherId!,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Announcement posted")),
    );
    _titleController.clear();
    _messageController.clear();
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
            child: SingleChildScrollView(
              child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.80), // background color
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _titleController,
                          decoration: const InputDecoration(labelText: "Title"),
                        ),
                        TextField(
                          controller: _messageController,
                          decoration:
                              const InputDecoration(labelText: "Message"),
                          maxLines: 3,
                        ),
                        const SizedBox(height: 12),
                        classes.isEmpty
                            ? const CircularProgressIndicator()
                            : DropdownButton<String>(
                                value: selectedClass,
                                items: classes
                                    .map((c) => DropdownMenuItem(
                                        value: c, child: Text(c)))
                                    .toList(),
                                onChanged: (val) =>
                                    setState(() => selectedClass = val),
                              ),
                        teachers.isEmpty
                            ? const CircularProgressIndicator()
                            : DropdownButton<int>(
                                value: selectedTeacherId,
                                items: teachers
                                    .map((t) => DropdownMenuItem<int>(
                                        value: t["teacher_id"],
                                        child: Text(t["teacher_name"])))
                                    .toList(),
                                onChanged: (val) =>
                                    setState(() => selectedTeacherId = val),
                              ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: _submit, child: const Text("Publish"))
                      ],
                    ),
                  )),
            ),
          ),
          Positioned(
            top: 20,
            left: 50,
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
                    'assets/images/announcement.png',
                    height: 30,
                    width: 30,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Announcements',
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
