import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'api_service.dart';

class StudentLinkPage extends StatefulWidget {
  const StudentLinkPage({super.key});

  @override
  State<StudentLinkPage> createState() => _StudentLinkPageState();
}

class _StudentLinkPageState extends State<StudentLinkPage> {
  final _baseUrlCtrl = TextEditingController(text: 'http://54.255.184.83:5000');
  final TextEditingController _urlCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  String? _studentClass;
  String? _url;
  String? _status;
  bool _loading = false;

  Future<void> _lookup() async {
    final api = ApiService(_baseUrlCtrl.text.trim());
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Enter your name")));
      return;
    }
    setState(() {
      _loading = true;
      _status = null;
      _url = null;
      _studentClass = null;
    });
    try {
      final className = await api.getClassByStudentName(name);
      final cl = await api.getLinkForClass(className);
      setState(() {
        _studentClass = className;
        _url = cl.url.isEmpty ? null : cl.url;
        _status = cl.url.isEmpty
            ? "No link set for $className yet."
            : "Loaded link for $className";
      });
    } catch (e) {
      setState(() => _status = "Error: $e");
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _open() async {
    if (_url == null || _url!.isEmpty) return;
    final uri = Uri.tryParse(_url!);
    if (uri == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Invalid URL")));
      return;
    }
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Could not open link")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      body: Stack(children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/vc_drone_view.png"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  const Color.fromARGB(255, 0, 0, 0).withOpacity(0.50),
                  BlendMode.darken,
                )),
          ),
        ),
        Positioned(
          top: 20,
          left: 50,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 65, vertical: 16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 0, 6, 75).withOpacity(0.8),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/qa.png',
                  height: 30,
                  width: 30,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Assignments',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 120, 16, 16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.80), // background color
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: ListView(
              children: [
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: "Your Name (as in DB)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _loading ? null : _lookup,
                  icon: _loading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.search),
                  label: const Text("Find My Class Link",
                      style: TextStyle(color: Color.fromARGB(255, 0, 6, 75))),
                ),
                const SizedBox(height: 16),
                if (_studentClass != null)
                  ListTile(
                    leading: const Icon(Icons.class_),
                    title: Text("Class: $_studentClass"),
                    subtitle: Text(_url == null || _url!.isEmpty
                        ? "No link available"
                        : _url!),
                  ),
                if (_status != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(_status!,
                        style: Theme.of(context).textTheme.bodySmall),
                  ),
                const SizedBox(height: 16),
                if (_url != null && _url!.isNotEmpty)
                  FilledButton.icon(
                    onPressed: _open,
                    icon: const Icon(Icons.open_in_new),
                    label: const Text("Open Link"),
                  ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
