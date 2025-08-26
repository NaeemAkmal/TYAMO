import 'package:flutter/material.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Emergency")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.warning, size: 80, color: Colors.red),
            const SizedBox(height: 24),
            const Text(
              "Emergency Contacts",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const Icon(Icons.phone, color: Colors.green),
                title: const Text("Police: 15"),
                trailing: IconButton(
                  icon: const Icon(Icons.call, color: Colors.blue),
                  onPressed: () {
                    // Call logic
                  },
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.local_hospital, color: Colors.red),
                title: const Text("Ambulance: 1122"),
                trailing: IconButton(
                  icon: const Icon(Icons.call, color: Colors.blue),
                  onPressed: () {
                    // Call logic
                  },
                ),
              ),
            ),
            // Add more emergency contacts...
          ],
        ),
      ),
    );
  }
}