import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String backendBase = "http://54.255.184.83:5000";

class TeacherAddReportPage extends StatefulWidget {
  const TeacherAddReportPage({super.key});

  @override
  State<TeacherAddReportPage> createState() => _TeacherAddReportPageState();
}

class _TeacherAddReportPageState extends State<TeacherAddReportPage> {
  bool loadingStudents = true;
  bool submitting = false;

  List<dynamic> students = [];
  int? selectedStudentId;

  final List<String> termOptions = const ["Term 1", "Term 2", "Term 3"];
  String? selectedTerm;

  DateTime selectedDate = DateTime.now();
  final TextEditingController remarksCtrl = TextEditingController();

  final List<Map<String, TextEditingController>> subjectRows = [];

  @override
  void initState() {
    super.initState();
    _loadStudents();
    _addSubjectRow();
  }

  @override
  void dispose() {
    remarksCtrl.dispose();
    for (final row in subjectRows) {
      row['subject']?.dispose();
      row['grade']?.dispose();
    }
    super.dispose();
  }

  // ---- Networking ----

  Future<void> _loadStudents() async {
    setState(() => loadingStudents = true);
    try {
      final res = await http.get(Uri.parse("$backendBase/student"));
      if (res.statusCode != 200) {
        throw Exception("Failed to fetch students (${res.statusCode})");
      }

      final data = jsonDecode(res.body);
      if (data is! List) throw Exception("Unexpected /student response");

      // Keep as list, but normalize id/name access later
      students = data;

      // Choose a safe initial value (first available id), or leave null
      final ids = students.map(_studentId).whereType<int>().toList();
      if (ids.isNotEmpty) {
        selectedStudentId ??= ids.first;
      } else {
        selectedStudentId = null;
      }
    } catch (e) {
      debugPrint("Error loading students: $e");
      students = [];
      selectedStudentId = null;
      _snack("Failed to load students");
    } finally {
      if (mounted) setState(() => loadingStudents = false);
    }
  }

  Future<void> _submit() async {
    // Basic validation
    if (selectedStudentId == null) {
      _snack("Please select a student");
      return;
    }
    if (selectedTerm == null || selectedTerm!.trim().isEmpty) {
      _snack("Please select a term");
      return;
    }

    // Build subjects list, filter out empty rows
    final subjects = <Map<String, String>>[];
    for (final row in subjectRows) {
      final subject = row['subject']!.text.trim();
      final grade = row['grade']!.text.trim();
      if (subject.isNotEmpty) {
        subjects.add({"subject": subject, "grade": grade});
      }
    }
    if (subjects.isEmpty) {
      _snack("Add at least one subject");
      return;
    }

    final payload = {
      "student_id": selectedStudentId,
      "term": selectedTerm,
      "date": _formatYmd(selectedDate),
      "remarks": remarksCtrl.text.trim(),
      "subjects": subjects,
    };

    setState(() => submitting = true);
    try {
      final res = await http.post(
        Uri.parse("$backendBase/progress_reports"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(payload),
      );

      if (res.statusCode == 201) {
        _snack("Report created ✅");
        // reset form (keep the student for convenience)
        setState(() {
          selectedTerm = null;
          selectedDate = DateTime.now();
          remarksCtrl.clear();
          for (final row in subjectRows) {
            row['subject']!.clear();
            row['grade']!.clear();
          }
          if (subjectRows.isEmpty) _addSubjectRow();
        });
      } else {
        final body = res.body.isNotEmpty ? res.body : "<empty>";
        _snack("Failed (${res.statusCode}): $body");
      }
    } catch (e) {
      debugPrint("Submit error: $e");
      _snack("Network error");
    } finally {
      if (mounted) setState(() => submitting = false);
    }
  }

  // ---- UI helpers ----

  void _addSubjectRow() {
    subjectRows.add({
      "subject": TextEditingController(),
      "grade": TextEditingController(),
    });
    setState(() {});
  }

  void _removeSubjectRow(int index) {
    final row = subjectRows.removeAt(index);
    row['subject']?.dispose();
    row['grade']?.dispose();
    setState(() {});
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // ---- Normalizers (handle different shapes/NULLs robustly) ----

  int? _studentId(dynamic s) {
    final raw =
        (s is Map) ? (s['id'] ?? s['id_student'] ?? s['user_id']) : null;
    if (raw == null) return null;
    if (raw is int) return raw;
    return int.tryParse(raw.toString());
  }

  String _studentName(dynamic s) {
    final name = (s is Map)
        ? (s['name'] ?? s['student_name'] ?? s['studentName'])
        : null;
    return (name?.toString().trim().isNotEmpty == true)
        ? name.toString()
        : "Unknown";
  }

  String _formatYmd(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return "$y-$m-$dd";
  }

  // ---- Build ----

  @override
  Widget _cardSection({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget build(BuildContext context) {
    final availableIds =
        students.map(_studentId).whereType<int>().toSet(); // safe IDs

    final safeStudentValue =
        (selectedStudentId != null && availableIds.contains(selectedStudentId))
            ? selectedStudentId
            : null;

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
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/vc_drone_view.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---- header card (scrolls with content) ----
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 6, 75).withOpacity(0.8),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/progressreport.png',
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Progress Report',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // ---- student ----
              _cardSection(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Student",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<int>(
                      value: safeStudentValue,
                      isExpanded: true,
                      hint: const Text("Select student"),
                      items: students
                          .map((s) {
                            final id = _studentId(s);
                            if (id == null) return null;
                            return DropdownMenuItem<int>(
                              value: id,
                              child: Text(_studentName(s)),
                            );
                          })
                          .whereType<DropdownMenuItem<int>>()
                          .toList(),
                      onChanged: (v) => setState(() => selectedStudentId = v),
                    ),
                  ],
                ),
              ),

              // ---- term ----
              _cardSection(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Term",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      value: (selectedTerm != null &&
                              termOptions.contains(selectedTerm))
                          ? selectedTerm
                          : null,
                      isExpanded: true,
                      hint: const Text("Select term"),
                      items: termOptions
                          .map((t) => DropdownMenuItem<String>(
                                value: t,
                                child: Text(t),
                              ))
                          .toList(),
                      onChanged: (v) => setState(() => selectedTerm = v),
                    ),
                  ],
                ),
              ),

              // ---- date ----
              _cardSection(
                child: Row(
                  children: [
                    Text("Date: ${_formatYmd(selectedDate)}"),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _pickDate,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[900],
                      ),
                      child: const Text(
                        "Pick Date",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              // ---- remarks ----
              _cardSection(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Remarks",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: remarksCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Optional remarks",
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              // ---- subjects ----
              _cardSection(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Subjects",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        ElevatedButton.icon(
                          onPressed: _addSubjectRow,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[900],
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text(
                            "Add",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    for (int i = 0; i < subjectRows.length; i++) ...[
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: TextField(
                              controller: subjectRows[i]["subject"],
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: "Subject",
                                filled: true,
                                fillColor: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: TextField(
                              controller: subjectRows[i]["grade"],
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: "Grade",
                                filled: true,
                                fillColor: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => _removeSubjectRow(i),
                            icon: const Icon(Icons.delete),
                            color: Colors.red,
                          )
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),

              // ---- submit ----
              _cardSection(
                child: ElevatedButton(
                  onPressed: submitting ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[900],
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: submitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Submit",
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
