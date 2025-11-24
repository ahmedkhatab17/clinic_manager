import 'package:flutter/material.dart';
import 'license_manager.dart';
import 'screens/patient_list_screen.dart';

class ActivationPage extends StatefulWidget {
  @override
  State<ActivationPage> createState() => _ActivationPageState();
}

class _ActivationPageState extends State<ActivationPage> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  Future<void> _activate() async {
    bool success = await LicenseManager.activate(_controller.text.trim());
    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PatientListScreen()),
      );
    } else {
      setState(() => _error = "❌ Invalid activation key!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Activate Clinic Manager")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Enter activation key to unlock this app:"),
            TextField(controller: _controller, obscureText: true),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _activate, child: const Text("Activate")),
          ],
        ),
      ),
    );
  }
}
