import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vcs_portal/Past_papers/Webview.dart'; // <-- add this package

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ElevenPastPaperPage(),
    );
  }
}

class ElevenPastPaperPage extends StatelessWidget {
  // Map of subjects with their respective links
  final Map<String, String> subjects = {
    "Mathematics": "https://drive.google.com/drive/folders/1hlIO68A27y6ABAZ0StvvWAF3i6HF-6cW?usp=drive_link",
    "Geography": "https://drive.google.com/drive/folders/1wPIUf9S_2tD3ODWLr-gQFrLd_D5q7krv?usp=drive_link",
    "Science": "https://drive.google.com/drive/folders/1aCZxnPNYsymXqvhmgqPr1jgL-x0TWZdw?usp=drive_link",
    "Civics": "https://drive.google.com/drive/folders/1m3vEtWpqOlbdIkyND9CmuSRNNelw5rgt?usp=drive_link",
    "Sinhala": "https://drive.google.com/drive/folders/1ar8qX-yFbsFIOpW5XDdoX8vBG3WIrol5?usp=drive_link",
    "Health": "https://drive.google.com/drive/folders/13qsfzaWyQJhqOLld4tp-el_5rKm_9Hxu?usp=drive_link",
    "ICT": "https://drive.google.com/drive/folders/1qB8PTGJVtso3K4B2GUxQ3YTX-v5GER4K?usp=drive_link",
    "Buddhism": "https://drive.google.com/drive/folders/1M69KrkFsHJCaOEGp9O9dT29Z--HUnklZ?usp=drive_link",
    "Catholic": "https://drive.google.com/drive/folders/1spnLki4iDQrVmryXeMyGiCKC6MJx2JZb?usp=drive_link",
    "Music": "https://drive.google.com/drive/folders/12xnZvX99b0TqFa-3Z2qhlC0WnEShFggI?usp=drive_link",
    "English": "https://drive.google.com/drive/folders/1UYHYRhpo23SRw244qKnpAI7AKFrqepEK?usp=drive_link",
    "Art": "https://drive.google.com/drive/folders/1SYxk5-_xxcazFMJLEc-TJUEW8cbpjFtg?usp=drive_link",
    "Dancing": "https://drive.google.com/drive/folders/1IthfYD7cgorfH4fX-ha7r4J0B_o5eZDw?usp=drive_link",
    "History": "https://drive.google.com/drive/folders/14W0q5H7O4UpF97WoYpva03OjQd4q4-T4?usp=drive_link",
    "Literature": "https://drive.google.com/drive/folders/1PFpd22vQJ5JPC5Dknk76ZiqZkCvgGEBP?usp=drive_link"
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/vc_drone_view.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.7),
                Colors.black.withOpacity(0.5),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Top bar
                Container(
                  color: const Color.fromARGB(255, 0, 6, 73),
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                          CircleAvatar(
                            backgroundImage:
                                AssetImage('assets/images/VC_icon.png'),
                            radius: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "VCS Portal",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      
                    ],
                  ),
                ),

                // Buttons row
                Container(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 0, 6, 73),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        child: Image.asset(
                          'assets/images/pastpapers.png',
                          height: 35,
                          width: 35,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 0, 6, 73),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 20,
                        ),
                        child: const Text(
                          "Upper Section",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 0, 6, 73),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        child: const Text(
                          "Gr.11",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Scrollable subjects
                Expanded(
                  child: Scrollbar(
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: subjects.keys.map((subject) {
                            return _subjectButton(subject,context);
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ), 
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Button widget with hyperlink
  Widget _subjectButton(String subject, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: GestureDetector(
      onTap: () async {
          final url = subjects[subject];
          Navigator.push(context,MaterialPageRoute(builder: (context)=>WebViewPage(url: url!)));
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 50),
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              subject,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
