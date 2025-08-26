import 'package:flutter/material.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  final List<Map<String, String>> activities = const [
    {"title": "Shared a photo", "time": "2 min ago"},
    {"title": "Posted a mood", "time": "10 min ago"},
    {"title": "Added diary entry", "time": "1 hour ago"},
    // Add more...
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Activity")),
      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: activities.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            leading: const Icon(Icons.person, color: Colors.purple),
            title: Text(activities[index]["title"]!),
            subtitle: Text(activities[index]["time"]!),
          ),
        ),
      ),
    );
  }
}