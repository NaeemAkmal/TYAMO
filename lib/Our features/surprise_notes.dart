import 'package:flutter/material.dart';

class SurpriseNotesScreen extends StatefulWidget {
  const SurpriseNotesScreen({super.key});

  @override
  State<SurpriseNotesScreen> createState() => _SurpriseNotesScreenState();
}

class _SurpriseNotesScreenState extends State<SurpriseNotesScreen> {
  final List<String> notes = ["You are awesome!", "Smile today 😊"];
  final TextEditingController _controller = TextEditingController();

  void addNote() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        notes.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Surprise Notes")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Write a surprise note...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: addNote,
              icon: const Icon(Icons.send),
              label: const Text("Send"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.card_giftcard, color: Colors.amber),
                    title: Text(notes[index]),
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