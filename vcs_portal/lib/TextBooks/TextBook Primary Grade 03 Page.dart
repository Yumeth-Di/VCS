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
      home: ThreeTextBookPage(),
    );
  }
}

class ThreeTextBookPage extends StatelessWidget {
  final List<String> subjects = [
    "Mathematics",
    "Sinhala Reading Book",
    "Sinhala WorkBook",
    "Computer Studies",
    "Buddhism",
    "Catholic",
    "ENV",
    "English",
    "G.K",
  ];

  // Map each subject to a unique link
  final Map<String, String> subjectLinks = {
    "Mathematics ":
        "https://docs.google.com/document/d/1TVdmQEbSOVHSRjK0XnbTcwjX_UijfvYLODwKNLwju2o/edit?tab=t.0",
    "Sinhala Reading Book":
        "http://www.edupub.gov.lk/Administrator/Sinhala/3/sinhala%20pb%20G-3/sinhala%20PB%20G-3.pdf",
    "Sinhala WorkBook":
        "http://www.edupub.gov.lk/Administrator/Sinhala/3/sinhala%20wb%20G-3/sinhala%20WB%20G-3.pdf",
    "Computer Studies":
        "https://docs.google.com/document/d/1HRHQDms5wwidR_k-gnjTmaA13-8ossYF8T_bmJDmtmA/edit?tab=t.0",
    "Buddhism":
        "https://docs.google.com/document/d/1yqh2Lp_p_9CWaTQfw0XzeMCHdMd39S6z0u6-nVX-ic4/edit?tab=t.0",
    "Catholic":
        "https://docs.google.com/document/d/1Jy0TBn1Ad3oFvL0zeu94ZTzm7sQpPo1O0xLDAFjX-3c/edit?tab=t.0",
    "ENV":
        "https://docs.google.com/document/d/15as6nzrjNBfDGt_wilevPBf0ESjsq27HmPBBx6wc4uA/edit?tab=t.0",
    "English":
        "https://docs.google.com/document/d/1sN5v1hw9JjJ6J3k48IXF47868SUw-2BK3Bf2h-IwRR8/edit?tab=t.0",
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
