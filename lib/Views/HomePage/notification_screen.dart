import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.notification_important, color: Colors.orange),
            title: Text("New message from Naeem"),
            subtitle: Text("5 mins ago"),
          ),
          ListTile(
            leading: Icon(Icons.notification_important, color: Colors.orange),
            title: Text("App update available"),
            subtitle: Text("1 hour ago"),
          ),
        ],
      ),
    );
  }
}