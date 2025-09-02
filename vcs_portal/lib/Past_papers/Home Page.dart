import 'package:flutter/material.dart';

void main() {
  runApp(VcsPortalApp());
}

class VcsPortalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VCS Portal',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {'label': 'Text Books', 'icon': 'lib/assets/bookshelf.png'},
    {'label': 'Calendar', 'icon': 'lib/assets/calendar.png'},
    {'label': 'Past Papers', 'icon': 'lib/assets/paper.png'},
    {'label': 'Quiz', 'icon': 'lib/assets/quiz.png'},
    {'label': 'E-Library', 'icon': 'lib/assets/online-library.png'},
    {'label': 'Announcement', 'icon': 'lib/assets/announcement.png'},
    {'label': 'AI Bot', 'icon': 'lib/assets/technical-support.png'},
    {'label': 'Progress Report', 'icon': 'lib/assets/result-card.png'},
    {'label': 'Questions', 'icon': 'lib/assets/question-mark.png'},
    {'label': 'Assignment', 'icon': 'lib/assets/qa.png'},
    {'label': 'Uploads', 'icon': 'lib/assets/file.png'},
    {'label': 'Settings', 'icon': 'lib/assets/cogwheel.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/vc_drone_view.png', // Add your image in assets/images
              fit: BoxFit.cover,
            ),
          ),

          // Overlay content
          SafeArea(
            child: Column(
              children: [
                SafeArea(
                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        color: const Color.fromARGB(255, 0, 6, 75),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset('lib/assets/VC_icon.png', height: 50),
                                const SizedBox(width: 10),
                                const Text(
                                  'VCS Portal',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProfilePage(),
                                  ),
                                );
                              },
                              child: CircleAvatar(
                                backgroundImage: AssetImage(
                                  'lib/assets/profile_icon.png',
                                ),
                                radius: 20,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
               
                      // ... your GridView.builder remains unchanged ...
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Grid Menu
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: menuItems.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 3,
                      mainAxisSpacing: 30,
                      childAspectRatio: 1.3,
                    ),
                    itemBuilder: (context, index) {
                      return Card(
                        color: Colors.white.withOpacity(0.85),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: InkWell(
                          onTap: () {
                            // TODO: Handle navigation or actions here
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                menuItems[index]['icon'],
                                height: 100,
                                width: 100,
                              ),
                              SizedBox(height: 8),
                              Text(
                                menuItems[index]['label'],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: const Color.fromARGB(255, 0, 6, 75),
      ),
      body: Center(
        child: Text(
          'This is your profile page!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
