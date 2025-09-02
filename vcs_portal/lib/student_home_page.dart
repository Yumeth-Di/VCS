import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vcs_portal/api_service.dart';
import 'package:vcs_portal/profile_page.dart';
import 'package:vcs_portal/settings_pages.dart';
import 'package:vcs_portal/student_progress_report.dart';
import 'package:vcs_portal/student_qa_screen.dart';
import 'package:vcs_portal/timetable_page.dart';
import 'package:vcs_portal/Past_papers/Past paper page one.dart';
import 'package:vcs_portal/TextBooks/TextBook Home Page.dart';
import 'package:vcs_portal/uploads_page.dart';
import 'package:vcs_portal/student_ann_page.dart';
import 'package:vcs_portal/QuizSelectPage.dart';
import 'package:vcs_portal/chat.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'chat_service.dart';
import 'package:vcs_portal/assignments_student.dart';

const double _iconSpacing = 30.0;
const double _imageSize = 50.0;
const double _buttonSizeMinHeight = 120.0;
const double _buttonSizeMinWidth = 160.0;
const double _buttonPadding = 10.0;
const double _iconFontSize = 12.0;
final Color _buttonColor = const Color.fromARGB(190, 255, 255, 255);
const Color _buttonTextColor = Colors.black;
const apiKey = "AIzaSyB1X5nOAzgQTzYIZc4c-JkwO_Li65fgpIY";

class StudentHomePage extends StatefulWidget {
  final String? username;
  final String? password;
  final String? role;
  final int studentId;
  final int userId;

  const StudentHomePage({
    super.key,
    required this.username,
    required this.password,
    required this.role,
    required this.userId,
    required this.studentId,
  });

  @override
  State<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  bool loadingClass = false;
  bool isLoadingStudentId = true;
  final _baseUrlCtrl = TextEditingController(text: 'http://54.255.184.83:5000');
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: const Color.fromARGB(225, 0, 6, 73),
          title: Row(
            children: [
              Image.asset('assets/images/VC_icon.png', height: 45, width: 45),
              const SizedBox(width: 10),
              const Text(
                '             VCS Portal',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                width: 80,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ProfilePage(
                              userId: widget.userId, role: widget.role!)));
                },
                child: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  backgroundImage: const AssetImage(
                    'assets/images/profile_icon.png',
                  ),
                  radius: 20,
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
            child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/vc_drone_view.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(children: [
            Expanded(
              child: Scrollbar(
                thumbVisibility: true,
                controller: _scrollController,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  controller: _scrollController,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 25),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              //TextBooks Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => TextBookPage()),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/textbooks.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Textbooks ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: _iconSpacing),
                            ElevatedButton(
                              //Calendar Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ),
                                  ),
                                ),

                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => TimetableScreen()),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/timetable.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Timetable ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: _iconSpacing),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ),
                                  ),
                                ),

                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => PastPaperPage()),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/pastpapers.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '    Past Papers ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: _iconSpacing),
                            ElevatedButton(
                              //Quizes Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ), // This makes the corners sharp, resulting in a square or rectangle
                                  ),
                                ),
                                // Additional styling like background color, padding, etc., can be added here
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => QuizSelectPage()),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/quizes.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '    Quizes  ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: _iconSpacing),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              //Ai Bot Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ), // This makes the corners sharp, resulting in a square or rectangle
                                  ),
                                ),
                                // Additional styling like background color, padding, etc., can be added here
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ChatApp(
                                          geminiService:
                                              GeminiService(apiKey))),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/aibot.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   AI bot ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: _iconSpacing),
                            ElevatedButton(
                              //Progress Report Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => StudentReportsPage(
                                        studentId: widget.studentId),
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/progressreport.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Progress report ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: _iconSpacing),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              //Questions Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),

                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                if (widget.studentId != null) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => StudentQAScreen(
                                          studentId: widget.studentId),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            'Student information not available. Please try again later.')),
                                  );
                                }
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/questions.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Q&A ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: _iconSpacing),
                            ElevatedButton(
                              //Announcements Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ), // This makes the corners sharp, resulting in a square or rectangle
                                  ),
                                ),
                                // Additional styling like background color, padding, etc., can be added here
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () async {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => StudentAnnPage(
                                        studentId: widget.studentId),
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/announcement.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Announcements  ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: _iconSpacing),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),

                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => UploadsPage(),
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/assignments.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '     Upload ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: _iconSpacing),
                            ElevatedButton(
                              //Assignments Button
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ), // This makes the corners sharp, resulting in a square or rectangle
                                  ),
                                ),
                                // Additional styling like background color, padding, etc., can be added here
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => StudentLinkPage()),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/qa.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '     Assignments ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => SettingsPageStudents(
                                          userId: widget.userId,
                                          role: widget.role!)),
                                );
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/settings.png',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Settings ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: _iconSpacing),
                            ElevatedButton(
                              style: ButtonStyle(
                                minimumSize: WidgetStateProperty.all<Size>(
                                  Size(_buttonSizeMinWidth,
                                      _buttonSizeMinHeight),
                                ),
                                shape: WidgetStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                backgroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                foregroundColor: WidgetStateProperty.all<Color>(
                                  _buttonColor,
                                ),
                                padding:
                                    WidgetStateProperty.all<EdgeInsetsGeometry>(
                                  EdgeInsets.all(_buttonPadding),
                                ), // Adjust padding as needed
                              ),
                              onPressed: () async {
                                final Uri url = Uri.parse(
                                    "https://vcsportalchess.netlify.app");
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(
                                    url,
                                    mode: LaunchMode.externalApplication,
                                  );
                                } else {
                                  throw 'Could not launch';
                                }
                              },
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/chess_icon.jpg',
                                    height: _imageSize,
                                    width: _imageSize,
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '   Chess ',
                                    style: TextStyle(
                                      color: _buttonTextColor,
                                      fontSize: _iconFontSize,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ]),
                ),
              ),
            )
          ]),
        )));
  }
}
