import 'package:flutter/material.dart';
import 'package:vcs_portal/teacher_ann_page.dart';
import 'package:vcs_portal/profile_page.dart';
import 'package:vcs_portal/settings_pages.dart';
import 'package:vcs_portal/teacher_progress_report.dart';
import 'package:vcs_portal/teacher_qa_screen.dart';
import 'package:vcs_portal/teacher_timetable_page.dart';
import 'package:vcs_portal/api_service.dart';
import 'package:vcs_portal/QuizListPage.dart';
import 'package:vcs_portal/assignments_teacher.dart';
import 'package:vcs_portal/student_table.dart';
import 'package:vcs_portal/chat.dart';
import 'chat_service.dart';
import 'package:vcs_portal/uploads_page.dart';

const double _iconSpacing = 35.0;
const double _imageSize = 50.0;
const double _buttonSizeMinHeight = 120.0;
const double _buttonSizeMinWidth = 150.0;
const double _buttonPadding = 10.0;
const double _iconFontSize = 12.0;
final Color _buttonColor = const Color.fromARGB(190, 255, 255, 255);
const Color _buttonTextColor = Colors.black;
const apiKey = "AIzaSyB1X5nOAzgQTzYIZc4c-JkwO_Li65fgpIY";

class TeacherHomePage extends StatefulWidget {
  final String? username;
  final String? password;
  final String? role;
  final int userId;
  final int teacher_id;

  const TeacherHomePage({
    super.key,
    required this.username,
    required this.password,
    required this.role,
    required this.teacher_id,
    required this.userId,
  });
  @override
  State<TeacherHomePage> createState() => _TeacherHomePageState();
}

class _TeacherHomePageState extends State<TeacherHomePage> {
  bool _isLoading = true;
  final _baseUrlCtrl = TextEditingController(text: 'http://54.255.184.83:5000');
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchTeacherId();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchTeacherId() async {
    setState(() {
      _isLoading = false;
    });
  }

  String getFirstName({required String fullName}) {
    // Split the string by space
    List<String> parts = fullName.trim().split(' ');
    // Return the first part
    return parts.isNotEmpty ? parts[0] : '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(225, 0, 6, 73),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/VC_icon.png', height: 45, width: 45),
            const SizedBox(width: 10),
            const Text(
              '               VCS Portal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              width: 85,
            ),
            GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(
                        userId: widget.userId,
                        role: 'student',
                      ),
                    ),
                  );
                },
                child: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  backgroundImage: const AssetImage(
                    'assets/images/profile_icon.png',
                  ),
                  radius: 20,
                )),
          ],
        ),
      ),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/images/vc_drone_view.png',
              ), // Path to your image
              fit: BoxFit.cover,
            ),
          ),
          child: Column(children: [
            SizedBox(
              height: 20,
            ),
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => StudentTablePage()),
                              );
                            },
                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/images/student.png',
                                  height: _imageSize,
                                  width: _imageSize,
                                ),
                                SizedBox(height: 5.0),
                                Text(
                                  '   Students ',
                                  style: TextStyle(
                                    color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => TeacherTimetableScreen()),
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
                                  '    Timetable ',
                                  style: TextStyle(
                                    color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                        geminiService: GeminiService(apiKey))),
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
                                    color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => QuizListPage()),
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
                                  '     Quizes  ',
                                  style: TextStyle(
                                    color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                            onPressed: _isLoading
                                ? null
                                : () {
                                    if (widget.teacher_id != null) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => TeacherQAScreen(
                                              teacherId: widget.teacher_id!),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                'Teacher information not available. Please try again later.')),
                                      );
                                    }
                                  },
                            child: _isLoading
                                ? Row(
                                    children: [
                                      SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.black),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        'Loading...',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: _iconFontSize,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    children: [
                                      Image.asset(
                                        'assets/images/questions.png',
                                        height: _imageSize,
                                        width: _imageSize,
                                      ),
                                      SizedBox(height: 5.0),
                                      Text(
                                        '     Questions ',
                                        style: TextStyle(
                                          color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => TeacherAnnPage()),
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
                                  '    Announcements  ',
                                  style: TextStyle(
                                    color: Colors.black,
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
                            //Uploads Button
                            style: ButtonStyle(
                              minimumSize: WidgetStateProperty.all<Size>(
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                  '  Upload ',
                                  style: TextStyle(
                                    color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => TeacherAddReportPage(),
                                  ));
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
                                  '    Progress report ',
                                  style: TextStyle(
                                    color: Colors.black,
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => SettingsPageTeachers(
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
                                  '  Settings ',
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
                                Size(_buttonSizeMinWidth, _buttonSizeMinHeight),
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
                                    builder: (_) => TeacherLinkPage()),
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
                                  '    Assignments ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: _iconFontSize,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
