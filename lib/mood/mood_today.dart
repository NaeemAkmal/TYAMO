import 'package:flutter/material.dart';

class MoodToday extends StatefulWidget {
  const MoodToday({super.key});

  @override
  State<MoodToday> createState() => _MoodTodayState();
}

class _MoodTodayState extends State<MoodToday> {
  String selectedMood = '';
  final TextEditingController _commentController = TextEditingController();

  final List<Map<String, dynamic>> moods = [
    {'emoji': '😊', 'label': 'Happy'},
    {'emoji': '😢', 'label': 'Sad'},
    {'emoji': '😡', 'label': 'Angry'},
    {'emoji': '😐', 'label': 'Neutral'},
    {'emoji': '😍', 'label': 'Love'},
    {'emoji': '🤒', 'label': 'Sick'},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "How are you feeling today?",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            children: moods.map((mood) {
              bool selected = selectedMood == mood['label'];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedMood = mood['label'];
                  });
                },
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected
                            ? Colors.purpleAccent
                            : Colors.grey[200],
                        border: Border.all(
                          color: selected ? Colors.purple : Colors.grey,
                          width: selected ? 3 : 1,
                        ),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        mood['emoji'],
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      mood['label'],
                      style: TextStyle(
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: selected ? Colors.purple : Colors.black54,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: _commentController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Any thoughts you'd like to share?",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              fillColor: Colors.white,
              filled: true,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purpleAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            ),
            icon: const Icon(Icons.save),
            label: const Text("Save Mood"),
            onPressed: () {
              // Save logic here (e.g., Firebase, local storage, etc.)
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Mood Saved: $selectedMood"),
                  backgroundColor: Colors.purple,
                ),
              );
              _commentController.clear();
            },
          ),
        ],
      ),
    );
  }
}
