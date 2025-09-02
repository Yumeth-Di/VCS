import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vcs_portal/Past_papers/Webview.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ThreePastPaperPage(),
    );
  }
}

class ThreePastPaperPage extends StatelessWidget {

  final List<String> subjects = [
    "Mathematics",
    "Sinhala",
    "Computer Studies",
    "Buddhism",
    "Catholic",
    "ENV",
    "English",
    "G.K", 
  ];

     final Map<String, String> subjectLinks = {
    "Mathematics": "https://drive.google.com/drive/folders/1fnFbz2lVEV0VcxS2AWGJDgeI3YASykbw?usp=drive_link",
    "Sinhala": "https://drive.google.com/drive/folders/1tZ2PnpUQefH1fsqCYTzR1-MOrDzVwlFO?usp=drive_link",
    "Computer Studies": "https://drive.google.com/drive/folders/1odVYC9aRiv4JhJcHed8MRS00vx7MuqJa?usp=drive_link",
    "Buddhism": "https://drive.google.com/drive/folders/17ROCWoTR7QK1IcRtdedgXfJfjZlM2yvA?usp=drive_link",
    "Catholic": "https://drive.google.com/drive/folders/19mcMOMXX3Xn0Y-7GMnzAEnuPAkZb_WIA?usp=drive_link",
    "ENV": "https://drive.google.com/drive/folders/1tE-r-JYrjQuRPFlQM-aqf27HjCNXgQVH?usp=drive_link",
    "English": "https://drive.google.com/drive/folders/1x5FGvL_MfNcNSlO1Bki-TZZ5rSdHnAFC?usp=drive_link",
    "G.K": "https://drive.google.com/drive/folders/1q1WfK6LW3UkC-7QAtWV2x0NhEdvmWVkc?usp=drive_link",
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
                            backgroundImage: AssetImage('assets/images/VC_icon.png'),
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
                          "Primary Section",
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
                          "Gr.03",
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
                          children: subjects.map((subject) {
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

  Widget _subjectButton(String subject, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: GestureDetector(
        onTap: () async {
          final url = subjectLinks[subject];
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
