import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class StudentReportsPage extends StatefulWidget {
  final int studentId;
  const StudentReportsPage({required this.studentId, Key? key})
      : super(key: key);

  @override
  State<StudentReportsPage> createState() => _StudentReportsPageState();
}

class _StudentReportsPageState extends State<StudentReportsPage> {
  List reports = [];
  bool loading = true;
  final backendBase = "http://54.255.184.83:5000";

  @override
  void initState() {
    super.initState();
    fetchReports();
  }

  Future<void> fetchReports() async {
    try {
      final resp = await http
          .get(Uri.parse("$backendBase/progress_reports/${widget.studentId}"));
      if (resp.statusCode == 200) {
        setState(() {
          reports = jsonDecode(resp.body);
          loading = false;
        });
      } else {
        throw Exception("Failed to load reports");
      }
    } catch (e) {
      print("Error fetching reports: $e");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(225, 0, 6, 73),
        title: Row(children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          Image.asset('assets/images/VC_icon.png', height: 40.0, width: 40.0),
          const SizedBox(width: 10),
          const Text(
            'VCS Portal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ]),
      ),
      body: Stack(
        children: [
          // background
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/vc_drone_view.png'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  const Color.fromARGB(255, 0, 0, 0).withOpacity(0.50),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // main content
          Padding(
            padding:
                const EdgeInsets.fromLTRB(16, 100, 16, 16), // push below button
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : reports.isEmpty
                    ? const Center(
                        child: Text("No reports found.",
                            style: TextStyle(color: Colors.white)),
                      )
                    : ListView.builder(
                        itemCount: reports.length,
                        itemBuilder: (context, index) {
                          final r = reports[index];
                          return Card(
                            margin: const EdgeInsets.all(8),
                            child: ListTile(
                              title: Text("Term: ${r['term']}"),
                              subtitle: Text("Date: ${r['date']}"),
                              trailing: const Icon(Icons.arrow_forward_ios),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ReportDetailsPage(report: r),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
          ),

          // top button
          Positioned(
            top: 20,
            left: 40,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 65, vertical: 16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 0, 6, 75).withOpacity(0.8),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/progressreport.png',
                      height: 30, width: 30),
                  const SizedBox(width: 8),
                  const Text(
                    'Progress Reports',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ReportDetailsPage extends StatelessWidget {
  final Map report;

  const ReportDetailsPage({required this.report, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final r = report;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(225, 0, 6, 73),
        title: Row(children: [
          Image.asset('assets/images/VC_icon.png', height: 40.0, width: 40.0),
          const SizedBox(width: 10),
          const Text(
            'VCS Portal',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ]),
      ),
      body: Stack(
        children: [
          // background
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/vc_drone_view.png'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  const Color.fromARGB(255, 0, 0, 0).withOpacity(0.50),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // main content
          Padding(
            padding:
                const EdgeInsets.fromLTRB(16, 100, 16, 16), // push below button
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Container(
                color:
                    const Color.fromARGB(255, 255, 255, 255).withOpacity(0.85),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Date: ${report['date']}",
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 9),
                    const Text("Remarks:",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(report['remarks'] ?? "No remarks."),
                    const SizedBox(height: 18),
                    const Text("Subjects & Grades:",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 9),
                    Table(
                      border: TableBorder.all(),
                      children: [
                        TableRow(children: [
                          Padding(
                              padding: const EdgeInsets.all(8),
                              child: const Text("Subject",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                          Padding(
                              padding: const EdgeInsets.all(8),
                              child: const Text("Grade",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold))),
                        ]),
                        for (var subj in report['subjects'])
                          TableRow(children: [
                            Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(subj['subject'])),
                            Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(subj['grade'])),
                          ]),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),

          // top button
          Positioned(
            top: 20,
            left: 40,
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 65, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 6, 75).withOpacity(0.8),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('assets/images/progressreport.png',
                        height: 30, width: 30),
                    const SizedBox(width: 8),
                    Text(
                      'Progress Report',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
