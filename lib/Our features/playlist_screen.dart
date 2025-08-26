import 'package:flutter/material.dart';

class PlaylistScreen extends StatelessWidget {
  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Playlist"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Favourite Songs",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: const Icon(Icons.music_note, color: Colors.purple),
                    title: const Text("Tum Hi Ho"),
                    subtitle: const Text("Arijit Singh"),
                    trailing: IconButton(
                      icon: const Icon(Icons.play_arrow, color: Colors.green),
                      onPressed: () {},
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.music_note, color: Colors.purple),
                    title: const Text("Dil Diyan Gallan"),
                    subtitle: const Text("Atif Aslam"),
                    trailing: IconButton(
                      icon: const Icon(Icons.play_arrow, color: Colors.green),
                      onPressed: () {},
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.music_note, color: Colors.purple),
                    title: const Text("Perfect"),
                    subtitle: const Text("Ed Sheeran"),
                    trailing: IconButton(
                      icon: const Icon(Icons.play_arrow, color: Colors.green),
                      onPressed: () {},
                    ),
                  ),
                  // More dummy songs...
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}