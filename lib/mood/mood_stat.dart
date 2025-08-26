import 'package:flutter/material.dart';

class MoodStats extends StatelessWidget {
  const MoodStats({super.key});

  final Map<String, int> stats = const {
    '😊 Happy': 10,
    '😢 Sad': 3,
    '😡 Angry': 2,
    '😍 Love': 5,
    '😐 Neutral': 7,
    '🤒 Sick': 1,
  };

  @override
  Widget build(BuildContext context) {
    final int total = stats.values.fold(0, (sum, val) => sum + val);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const Text(
            "Mood Statistics (Last 30 Days)",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          ...stats.entries.map((entry) {
            final percent = total == 0 ? 0 : ((entry.value / total) * 100).toStringAsFixed(1);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  SizedBox(width: 36, child: Text(entry.key.split(' ')[0], style: const TextStyle(fontSize: 22))),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: total == 0 ? 0 : entry.value / total,
                      color: Colors.purpleAccent,
                      backgroundColor: Colors.purple[50],
                    ),
                  ),
                  SizedBox(width: 50, child: Text("${entry.value} ($percent%)", textAlign: TextAlign.end)),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}