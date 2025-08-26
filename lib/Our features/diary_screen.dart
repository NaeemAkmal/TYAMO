import 'package:flutter/material.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  final List<String> entries = ["Had fun at the park!", "Watched a movie together."];
  final TextEditingController _controller = TextEditingController();

  void addEntry() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        entries.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Diary")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: "Add a diary entry...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: addEntry,
              icon: const Icon(Icons.book),
              label: const Text("Save Entry"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.favorite, color: Colors.pink),
                    title: Text(entries[index]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}