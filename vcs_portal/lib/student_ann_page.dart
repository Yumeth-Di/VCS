import 'package:flutter/material.dart';
import 'api_service.dart';
import 'models.dart';

class StudentAnnPage extends StatefulWidget {
  final int studentId;
  const StudentAnnPage({super.key, required this.studentId});

  @override
  State<StudentAnnPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentAnnPage> {
  late Future<List<Announcement>> _future;

  @override
  void initState() {
    super.initState();
    _future = Api_Service.getStudentAnnouncements(widget.studentId);
  }

  void _openAnnouncement(Announcement a) async {
    if (a.isNew) {
      await Api_Service.markViewed(a.id, widget.studentId);
      setState(() => a.isNew = false);
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(a.title),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("By: ${a.teacherName}"),
            const SizedBox(height: 8),
            Text(a.message),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"))
        ],
      ),
    );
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
            child: FutureBuilder<List<Announcement>>(
              future: _future,
              builder: (ctx, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snap.hasError) {
                  return Center(
                      child: Text(
                    "Error: ${snap.error}",
                    style: TextStyle(color: Colors.white),
                  ));
                }
                final anns = snap.data!;
                if (anns.isEmpty)
                  return const Center(
                      child: Text(
                    "No announcements",
                    style: TextStyle(color: Colors.white),
                  ));

                return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
                    child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white
                              .withOpacity(0.80), // background color
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: ListView.builder(
                          itemCount: anns.length,
                          itemBuilder: (ctx, i) {
                            final a = anns[i];
                            return ListTile(
                              title: Text(a.title),
                              subtitle: Text(
                                  "From ${a.teacherName} • ${a.className}"),
                              trailing: a.isNew
                                  ? const Icon(Icons.fiber_new,
                                      color: Colors.red)
                                  : const Icon(Icons.check_circle,
                                      color: Colors.green),
                              onTap: () => _openAnnouncement(a),
                            );
                          },
                        )));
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
