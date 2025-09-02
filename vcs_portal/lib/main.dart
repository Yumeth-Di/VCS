import 'dart:io';
import 'Initial_page_loader.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'get_started_page.dart';
import 'student_home_page.dart';
import 'teacher_home_page.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

void main() {
  if (Platform.isAndroid) {
    WebViewPlatform.instance = AndroidWebViewPlatform();
  } else if (Platform.isIOS) {
    WebViewPlatform.instance = WebKitWebViewPlatform();
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Future<Widget> _getInitialPage() async {
    final prefs = await SharedPreferences.getInstance();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    String? role = prefs.getString('role');
    String? username = prefs.getString('username');
    String? password = prefs.getString('password');
    int? studentId = prefs.getInt('studentId');
    int? TeacherId = prefs.getInt('TeacherId');
    int? userId = prefs.getInt('userId');

    if (isLoggedIn &&
        role != null &&
        username != null &&
        password != null &&
        studentId != null &&
        TeacherId != null) {
      if (role == "student") {
        return StudentHomePage(
          username: username,
          password: password,
          role: role,
          studentId: studentId,
          userId: userId!,
        );
      } else if (role == "teacher") {
        return TeacherHomePage(
            username: username,
            password: password,
            role: role,
            teacher_id: TeacherId,
            userId: userId!);
      }
    }
    return GetStartedPage();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VCS Portal',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: InitialPageDecider(), // ✅ delegate async logic here
    );
  }
}
