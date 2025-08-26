import 'package:flutter/material.dart';

class MoodHistory extends StatelessWidget {
  const MoodHistory({super.key});

  // Dummy data
  final List<Map<String, String>> history = const [
    {'date': '2025-07-30', 'mood': '😊', 'comment': 'Had a great day!'},
    {'date': '2025-07-29', 'mood': '😢', 'comment': 'Missed my friend.'},
    {'date': '2025-07-28', 'mood': '😍', 'comment': 'Loved the new music.'},
    {'date': '2025-07-27', 'mood': '😡', 'comment': 'Traffic was horrible!'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: history.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final entry = history[index];
        return ListTile(
          leading: Text(entry['mood']!, style: const TextStyle(fontSize: 32)),
          title: Text(entry['date']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(entry['comment']!),
          tileColor: Colors.grey[100],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        );
      },
    );
  }
}