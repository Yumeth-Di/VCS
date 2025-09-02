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
      home: SevenPastPaperPage(),
    );
  }
}

class SevenPastPaperPage extends StatelessWidget {
  // Map of subjects with their respective links
  final Map<String, String> subjects = {
    "Mathematics": "https://drive.google.com/drive/folders/19iHppoCRxtTkObdBqvBjCPkhI-reOHke?usp=drive_link",
    "Geography": "https://drive.google.com/drive/folders/13vgKBzMqUXLXI7fSQ0_2P5ulHXXnsS_M?usp=drive_link",
    "Science": "https://drive.google.com/drive/folders/1ocZxGoWGEGYDQON2O0k-rHAJuYIf_-x5?usp=drive_link",
    "Civics": "https://drive.google.com/drive/folders/1jFbD_mF9GXCjvp7vLHc3nAL9Vf0SwFMF?usp=drive_link",
    "Sinhala": "https://drive.google.com/drive/folders/1ZjSKKEwnJnY2jZz11hfj84EczJXtSri9?usp=drive_link",
    "Health": "https://drive.google.com/drive/folders/1B4-e9ECZ35MxA8Qf9w4HDUqwU-xKMn8Y?usp=drive_link",
    "ICT": "https://drive.google.com/drive/folders/1ZDhESDKdJf1MxoxzlX9vkkaoPF1Vg9ae?usp=drive_link",
    "Chinese": "https://drive.google.com/drive/folders/1VHvaMKgx9yrZd67g0_4u4_NKHghgKTEt?usp=drive_link",
    "Hindi": "https://drive.google.com/drive/folders/1LFyDnmRJCiuQfhQ6hnVhS4SYuN8FFxHI?usp=drive_link",
    "Buddhism": "https://drive.google.com/drive/folders/1DaqhBtO5mFupAVQGht2oU-DVfBF8U15E?usp=drive_link",
    "Catholic": "https://drive.google.com/drive/folders/19iblvZHD-oRoebisdHq7p2wQBUitPWMr?usp=drive_link",
    "Music": "https://drive.google.com/drive/folders/1_z3-RKfQyIZVLZlxBF5oDpoeUsBIKgtm?usp=drive_link",
    "English": "https://drive.google.com/drive/folders/1h7rGEjGtPf7ppclFbwQMKtKSvNZhjPZT?usp=drive_link",
    "Art": "https://drive.google.com/drive/folders/1zyRGv9wVMDXR9hmq7rwFdt4Mx9tgMpAn?usp=drive_link",
    "Tamil": "https://drive.google.com/drive/folders/1PokM-mvU0LPSm9huqD4O330ilkH6QpnF?usp=drive_link",
    "Dancing": "https://drive.google.com/drive/folders/1TlpBrB5JULodgOrstuGIdrja3v2Yqbte?usp=drive_link",
    "History": "https://drive.google.com/drive/folders/1eUUI9ZoFzXIwUGgTXmeQVvtrMdANqq2Y?usp=drive_link",
    "G.K": "https://drive.google.com/drive/folders/1aCl4ksq7yJEJi-xdV-HnVsKtXHFcFTjt?usp=drive_link",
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
