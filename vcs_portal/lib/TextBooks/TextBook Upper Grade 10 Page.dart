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
      home: TenTextBookPage(),
    );
  }
}

class TenTextBookPage extends StatelessWidget {
  final List<String> subjects = [
    "Mathematics I",
    "Mathematics II",
    "Geography",
    "Science I",
    "Science II",
    "Civics",
    "Sinhala",
    "Sinhala Lit",
    "Health",
    "ICT",
    "B.S",
    "Buddhism",
    "Catholic",
    "Music",
    "Literature",
    "English Reading Book",
    "English WorkBook",
    "Art",
    "Dancing",
    "History",
  ];

  // Map each subject to a unique link
  final Map<String, String> subjectLinks = {
    "Mathematics I":
        "https://drive.google.com/file/d/19U_XHsywuHVYr5uBMRpbXEVLmMS9PM4i/view?usp=drive_link",
    "Mathematics II":
        "https://drive.google.com/file/d/1XnFpJ5ItaAdCLp2sNF1aTMWui7tzlG1W/view?usp=drive_link",
    "Geography":
        "https://drive.google.com/file/d/16I2tI3Aw-3R8CEeojZnD1EciK85FRUqz/view?usp=drive_link",
    "Science I":
        "https://drive.google.com/file/d/1gM8FgXUh0y-gk2Twsb5IPdsFa8HR0c9p/view?usp=drive_link",
    "Science II":
        "https://drive.google.com/file/d/1qn0r_9BMMtb1dRWGQ7ENXx6X2N4RDcKc/view?usp=drive_link",
    "Civics":
        "https://drive.google.com/file/d/1s2xguK9EIHm3vHytwC-KKVt09EU0gEC5/view?usp=drive_link",
    "Sinhala":
        "https://drive.google.com/file/d/1KLrSDpYZPkdA462ZbYSggneTRR0qZGtO/view?usp=drive_link",
    "Sinhala Lit":
        "https://drive.google.com/file/d/1dNujMA2iPmdvGKEJ6WrvzMzcwEzudTo8/view?usp=drive_link",
    "Health":
        "https://drive.google.com/file/d/1S9l4i8nWnwqTRMcAfBXMAUy9Oa5wxaFR/view?usp=drive_link",
    "ICT":
        "https://drive.google.com/file/d/149MgD8sC8JpA5b5AsV0B_4BvMp89Ijvm/view?usp=drive_link",
    "B.S":
        "https://drive.google.com/file/d/1FyyPc9GG-Pe6Wz5ZccS2VECpzWW4KjP6/view?usp=drive_link",
    "Buddhism":
        "https://docs.google.com/document/d/1yqh2Lp_p_9CWaTQfw0XzeMCHdMd39S6z0u6-nVX-ic4/edit?tab=t.0",
    "Catholic":
        "https://drive.google.com/file/d/17Cm-mzLvwhSyoguCUEnYAX4Ca31Pjap0/view?usp=drive_link",
    "Music":
        "https://docs.google.com/document/d/15as6nzrjNBfDGt_wilevPBf0ESjsq27HmPBBx6wc4uA/edit?tab=t.0",
    "Literature":
        "https://drive.google.com/file/d/1zF04R1LwUeM1UbsnN89WGOOBMjEfE58D/view?usp=drive_link",
    "English Reading Book":
        "https://drive.google.com/file/d/1WnqzJ-wopEqsSx2kogH-lWKR8lCQBxqt/view?usp=drive_link",
    "English WorkBook":
        "https://drive.google.com/file/d/1WnqzJ-wopEqsSx2kogH-lWKR8lCQBxqt/view?usp=drive_link",
    "Art":
        "https://docs.google.com/document/d/1THrSLtmywV6DGizrlUQx_u-bLGyXJ3IY0Up4dTxnn6M/edit?tab=t.0",
    "Dancing":
        "https://docs.google.com/document/d/1ofmXrwVYW_qH7JOQzAte1zCvfOtJzr5Zo2UpfvEVE9Q/edit?tab=t.0",
    "History":
        "https://drive.google.com/file/d/1R6L4hcTzV1QTMGCkRNigmsqw8djwqCVj/view?usp=drive_link",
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
                          "Gr.10",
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
