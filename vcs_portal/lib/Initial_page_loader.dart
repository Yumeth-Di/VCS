import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'get_started_page.dart';
import 'student_home_page.dart';
import 'teacher_home_page.dart';

class InitialPageDecider extends StatelessWidget {
  const InitialPageDecider({super.key});

  Future<Widget> _getInitialPage() async {
    final prefs = await SharedPreferences.getInstance();
    print("Prefs loaded");

    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    String? role = prefs.getString('role');
    String? username = prefs.getString('username');
    String? password = prefs.getString('password');
    int? studentId = prefs.getInt('studentId');
    int? teacherId = prefs.getInt('TeacherId');
    int? userId = prefs.getInt('userId');

    print(
        "isLoggedIn: $isLoggedIn, role: $role, username: $username, studentId: $studentId, teacherId: $teacherId, userId: $userId");

    if (isLoggedIn &&
        role != null &&
        username != null &&
        password != null &&
        userId != null) {
      if (role == "student" && studentId != null) {
        print("Going to StudentHomePage");
        return StudentHomePage(
          username: username,
          password: password,
          role: role,
          studentId: studentId,
          userId: userId,
        );
      } else if (role == "teacher" && teacherId != null) {
        print("Going to TeacherHomePage");
        return TeacherHomePage(
          username: username,
          password: password,
          role: role,
          teacher_id: teacherId,
          userId: userId,
        );
      }
    }

    print("Going to GetStartedPage");
    return GetStartedPage();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _getInitialPage(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text("Error: ${snapshot.error}")),
          );
        } else {
          return snapshot.data ?? GetStartedPage();
        }
      },
    );
  }
}
