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
      home: SevenTextBookPage(),
    );
  }
}

class SevenTextBookPage extends StatelessWidget {
  final List<String> subjects = [
    "Mathematics I",
    "Mathematics II",
    "Geography",
    "Science I",
    "Science II",
    "Civics",
    "Sinhala",
    "Health",
    "ICT",
    "ICT WorkBook",
    "Chinese",
    "Buddhism",
    "Catholic",
    "Music",
    "English Reading Book",
    "English WorkBook",
    "Art",
    "Tamil",
    "Dancing",
    "History",
    "G.K",
  ];

  // Map each subject to a unique link
  final Map<String, String> subjectLinks = {
    "Mathematics I":
        "http://www.edupub.gov.lk/Administrator/English/7/maths%20G-7%20P-I%20E/maths%20G-7%20%20P-I%20E.pdf",
    "Mathematics II":
        "http://www.edupub.gov.lk/Administrator/English/7/maths%20G-7%20P-II%20E/maths%20G-7%20P-II%20E.pdf",
    "Geography":
        "http://www.edupub.gov.lk/Administrator/English/7/Geography%20G%207(%20E)/c1.pdf",
    "Science I":
        "http://www.edupub.gov.lk/Administrator/English/7/science%20G-7%20P-I%20E/science%20G-7%20P-I%20E.pdf",
    "Science II":
        "http://www.edupub.gov.lk/Administrator/English/7/science%20G-7%20P-II%20E/science%20G-7%20P-II%20E.pdf",
    "Civics":
        "http://www.edupub.gov.lk/Administrator/English/7/civicG-7%20E/Civic%20Edu%20G7%20(E)%20PDF.pdf",
    "Sinhala":
        "http://www.edupub.gov.lk/Administrator/Sinhala/7/sinhala%20lan%20g-7/sinhala%20la%20%20G-7.pdf",
    "Health":
        "http://www.edupub.gov.lk/Administrator/English/7/health%20G-7%20E/health%20G-7%20E.pdf",
    "ICT":
        "http://www.edupub.gov.lk/Administrator/English/7/ict%20G-7%20RB%20E/ict%20G-7%20E%20RB.pdf",
    "ICT WorkBook":
        "http://www.edupub.gov.lk/Administrator/English/7/ict%20G-7%20E%20WB/ICT_Work%20Book_Grade%2007.pdf",
    "Chinese":
        "https://docs.google.com/document/d/1ueJmP2qa0u2KYpLwVtV6z-mz8eMOCeTfzPBgYTLiM_A/edit?tab=t.0",
    "Buddhism":
        "https://docs.google.com/document/d/1yqh2Lp_p_9CWaTQfw0XzeMCHdMd39S6z0u6-nVX-ic4/edit?tab=t.0",
    "Catholic":
        "http://www.edupub.gov.lk/Administrator/English/7/G7/G-7%20catholicim.pdf",
    "Music":
        "https://docs.google.com/document/d/15as6nzrjNBfDGt_wilevPBf0ESjsq27HmPBBx6wc4uA/edit?tab=t.0",
    "English Reading Book":
        "http://www.edupub.gov.lk/Administrator/English/6/english%20PB%20G-6/english%20PB%20G-6.pdf",
    "English WorkBook":
        "http://www.edupub.gov.lk/Administrator/English/7/en%20wb%20g-7/en%20WB%20G-7.pdf",
    "Art":
        "https://docs.google.com/document/d/1THrSLtmywV6DGizrlUQx_u-bLGyXJ3IY0Up4dTxnn6M/edit?tab=t.0",
    "Tamil":
        "http://www.edupub.gov.lk/Administrator/Tamil/7/tamil%20lan%20G-7/Tamil%20lang%20&%20lit%20G7.pdf",
    "Dancing":
        "https://docs.google.com/document/d/1ofmXrwVYW_qH7JOQzAte1zCvfOtJzr5Zo2UpfvEVE9Q/edit?tab=t.0",
    "History":
        "http://www.edupub.gov.lk/Administrator/English/7/history%20g7%20E/history%20G-7%20E.pdf",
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
                          "Gr.07",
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
