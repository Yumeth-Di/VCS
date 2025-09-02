import 'package:flutter/material.dart';
import 'login_page.dart';

class GetStartedPage extends StatefulWidget {
  const GetStartedPage({super.key});

  @override
  State<GetStartedPage> createState() => _GetStartedPageState();
}

class _GetStartedPageState extends State<GetStartedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/images/vc_drone_view.png',
              ),
              fit: BoxFit.cover, // Adjust how the image fits the container
            ),
          ),
          child: Container(
            alignment: Alignment.center,
            margin: EdgeInsets.all(30.0),
            padding: EdgeInsets.all(30.0),
            decoration: BoxDecoration(
              color: const Color.fromARGB(120, 255, 255, 255),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/VC_icon.png',
                  width: 150,
                  height: 150,
                ),
                Text(
                  'Welcome to the Vidura College Student Portal',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.0),
                Text(
                  'The place where all of your academic work are organized and kept in place.',
                  style: TextStyle(color: Colors.black),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10.0),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 36, 66),
                    foregroundColor: Colors.white,
                    minimumSize: Size(60, 60),
                  ),
                  child: Text('Login and Get started'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
