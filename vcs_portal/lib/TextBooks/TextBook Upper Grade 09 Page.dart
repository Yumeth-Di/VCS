import 'package:flutter/material.dart';
import 'WebView_page.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this package

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NineTextBookPage(),
    );
  }
}

class NineTextBookPage extends StatelessWidget {
  final List<String> subjects = [
    "Mathematics I",
    "Mathematics II",
    "Mathematics III",
    "Geography",
    "Science I",
    "Science II",
    "Civics",
    "Sinhala",
    "Health",
    "ICT",
    "ICT WorkBook",
    "Buddhism",
    "Catholic",
    "Music",
    "English Reading Book",
    "English WorkBook",
    "Art",
    "Dancing",
    "History",
    "G.K",
  ];

  // Map each subject to a unique link
  final Map<String, String> subjectLinks = {
    "Mathematics I":
        "http://www.edupub.gov.lk/Administrator/English/9/maths%20G-9%20P-I%20E/maths%20G-9%20P-%20IE.pdf",
    "Mathematics II":
        "http://www.edupub.gov.lk/Administrator/English/9/maths%20G-9%20P-II%20S/maths%20G9%20P-II%20E.pdf",
    "Mathematics III":
        "http://www.edupub.gov.lk/Administrator/English/9/maths%20G-9%20P-III%20E/maths%20G-9%20P-III%20E.pdf",
    "Geography":
        "http://www.edupub.gov.lk/Administrator/English/9/geo%20G-9%20E/geo%20G-9%20E.pdf",
    "Science I":
        "http://www.edupub.gov.lk/Administrator/English/9/science%20G-9%20P-I%20E/science%20G-9%20P-I%20E.pdf",
    "Science II":
        "http://www.edupub.gov.lk/Administrator/English/9/science%20G-9%20P-II%20E/Science%20Part%20II%20English%20G-9.pdf",
    "Civics":
        "http://www.edupub.gov.lk/Administrator/English/9/civic%20G-9%20E/civic%20G-9%20E.pdf",
    "Sinhala":
        "http://www.edupub.gov.lk/Administrator/Sinhala/9/sin%20g-9/sinhala%20g9.pdf",
    "Health":
        "http://www.edupub.gov.lk/Administrator/English/9/health%20G9%20E/health%20G9%20E.pdf",
    "ICT":
        "http://www.edupub.gov.lk/Administrator/English/9/ict%20G-9%20RB%20E/ICT%20reading%20G-9%20E.pdf",
    "ICT WorkBook":
        "http://www.edupub.gov.lk/Administrator/English/9/ict%20G-9%20E%20WB/ICT%20G-9%20E%20WB.pdf",
    "Buddhism":
        "https://docs.google.com/document/d/1yqh2Lp_p_9CWaTQfw0XzeMCHdMd39S6z0u6-nVX-ic4/edit?tab=t.0",
    "Catholic":
        "http://www.edupub.gov.lk/Administrator/English/9/Catholicism%20G-9%20E/catholicism%20G-9.pdf",
    "Music":
        "https://docs.google.com/document/d/15as6nzrjNBfDGt_wilevPBf0ESjsq27HmPBBx6wc4uA/edit?tab=t.0",
    "English Reading Book":
        "http://www.edupub.gov.lk/Administrator/English/9/en%20pb%20g-9/english%20pb%20G-9.pdf",
    "English WorkBook":
        "http://www.edupub.gov.lk/Administrator/English/9/en%20wb%20g-9/en%20wb%20g-9.pdf",
    "Art":
        "https://docs.google.com/document/d/1THrSLtmywV6DGizrlUQx_u-bLGyXJ3IY0Up4dTxnn6M/edit?tab=t.0",
    "Dancing":
        "https://docs.google.com/document/d/1ofmXrwVYW_qH7JOQzAte1zCvfOtJzr5Zo2UpfvEVE9Q/edit?tab=t.0",
    "History":
        "http://www.edupub.gov.lk/Administrator/English/9/history%20g9%20E/history%20G-9%20E.pdf",
    "G.K":
        "https://docs.google.com/document/d/1IT-rcrLTRSP7nRbrleCmJzyhSsn86fp3uOj_rxqLFYk/edit?tab=t.0",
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
                          Image.asset('assets/images/VC_icon.png', height: 40),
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
                          'assets/images/textbooks.png',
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
                          "Gr.09",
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
                            return _subjectButton(subject, context);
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
          print("webview buttton clicked");
          final url = subjectLinks[subject];
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => WebViewPage(url: url!)));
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
