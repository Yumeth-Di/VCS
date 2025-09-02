import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _role = "student"; // default role
  String? _selectedClass;
  List<String> _classes = [];

  @override
  void initState() {
    super.initState();
    _fetchClasses();
  }

  Future<void> _fetchClasses() async {
    try {
      final response = await http.get(Uri.parse(
          "http://54.255.184.83:5000/class")); // replace with your server IP
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          _classes = data.map((c) => c.toString()).toList();
        });
      }
    } catch (e) {
      print("Error fetching classes: $e");
    }
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final response = await http.post(
      Uri.parse("http://54.255.184.83:5000/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": _usernameController.text.trim(),
        "password": _passwordController.text.trim(),
        "role": _role,
        if (_role == "student") "class": _selectedClass,
      }),
    );

    if (response.statusCode == 200) {
      final res = jsonDecode(response.body);
      if (res["status"] == "success") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registration successful")),
        );
      } else if (res["status"] == "exists") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Username already exists")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${res['message']}")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Server error")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color.fromARGB(225, 0, 6, 73),
        title: Row(children: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back, color: Colors.white),
          ),
          Image.asset(
            'assets/images/VC_icon.png',
            height: 40.0,
            width: 40.0,
          ),
          SizedBox(
            width: 10,
          ),
          Text(
            'VCS Portal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ]),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset(
            "assets/images/vc_drone_view.png",
            fit: BoxFit.cover,
          ),

          Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color:
                      const Color.fromARGB(255, 255, 255, 255).withOpacity(0.6),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _usernameController,
                        style: const TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255)),
                        decoration: InputDecoration(
                          labelText: "Username",
                          labelStyle: const TextStyle(
                              color: Color.fromARGB(179, 0, 0, 0)),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 255, 255, 255)
                              .withOpacity(0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter username"
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: const TextStyle(
                              color: Color.fromARGB(179, 0, 0, 0)),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 255, 255, 255)
                              .withOpacity(0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? "Enter password"
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // Role dropdown
                      DropdownButtonFormField<String>(
                        value: _role,
                        dropdownColor: const Color.fromARGB(221, 255, 255, 255),
                        style: const TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255)),
                        decoration: InputDecoration(
                          labelText: "Role",
                          labelStyle: const TextStyle(
                              color: Color.fromARGB(179, 0, 0, 0)),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 255, 255, 255)
                              .withOpacity(0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: "student",
                            child: Text("Student"),
                          ),
                          DropdownMenuItem(
                            value: "teacher",
                            child: Text("Teacher"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _role = value!;
                            _selectedClass = null;
                          });
                        },
                      ),
                      const SizedBox(height: 16),

                      // Class dropdown only for students
                      if (_role == "student")
                        DropdownButtonFormField<String>(
                          value: _selectedClass,
                          dropdownColor: Colors.black87,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Class",
                            labelStyle: const TextStyle(
                                color: Color.fromARGB(179, 0, 0, 0)),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.1),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          items: _classes
                              .map((cls) => DropdownMenuItem(
                                    value: cls,
                                    child: Text(cls),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedClass = value;
                            });
                          },
                          validator: (value) =>
                              _role == "student" && value == null
                                  ? "Please select a class"
                                  : null,
                        ),

                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(225, 0, 6, 73),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            "Register",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
