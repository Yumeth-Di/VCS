import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';

class UploadsPage extends StatefulWidget {
  const UploadsPage({super.key});

  @override
  State<UploadsPage> createState() => _UploadsPageState();
}

class _UploadsPageState extends State<UploadsPage> {
  final List<String> _driveLinks = [];
  final TextEditingController _linkController = TextEditingController();
  final TextEditingController _recipientController = TextEditingController();

  final RegExp _emailRegex =
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'); // simple email validation

  void _addDriveLink() {
    final link = _linkController.text.trim();
    if (link.isNotEmpty && !_driveLinks.contains(link)) {
      setState(() {
        _driveLinks.add(link);
      });
      _linkController.clear();
    }
  }

  void _removeDriveLink(String link) {
    setState(() {
      _driveLinks.remove(link);
    });
  }

  Future<void> _sendEmail() async {
    final recipient = _recipientController.text.trim();
    if (recipient.isEmpty || !_emailRegex.hasMatch(recipient)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid recipient email")),
      );
      return;
    }

    final subject = "Shared Google Drive Files";
    final body = _driveLinks.isEmpty
        ? "No files selected."
        : "Here are the Google Drive files:\n\n${_driveLinks.join("\n")}";

    final email = Email(
      body: body,
      subject: subject,
      recipients: [recipient],
      isHTML: false,
    );

    try {
      await FlutterEmailSender.send(email);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email draft opened in Gmail")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload Google Drive Files"),
        backgroundColor: Colors.blue.shade900,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/vc_drone_view.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Recipient field
              TextField(
                controller: _recipientController,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Colors.white70,
                  labelText: "Recipient Email",
                  hintText: "Enter recipient email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // Drive link input
              TextField(
                controller: _linkController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white70,
                  labelText: "Paste Google Drive link",
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: _addDriveLink,
                  ),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // List of Drive links
              Expanded(
                child: _driveLinks.isEmpty
                    ? const Center(
                        child: Text(
                          "No files added yet",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _driveLinks.length,
                        itemBuilder: (context, index) {
                          final link = _driveLinks[index];
                          return Card(
                            color: Colors.white.withOpacity(0.85),
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              leading: const Icon(Icons.link,
                                  color: Colors.blueAccent),
                              title: Text(
                                link,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _removeDriveLink(link),
                              ),
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 20),

              // Send button
              ElevatedButton.icon(
                onPressed: _sendEmail,
                icon: const Icon(Icons.send),
                label: const Text("Send via Gmail"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: Colors.blue.shade900,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
