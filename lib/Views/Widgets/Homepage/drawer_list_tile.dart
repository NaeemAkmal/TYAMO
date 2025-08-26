import 'package:flutter/material.dart';

class DrawerListTile extends StatelessWidget {
  final IconData iconname;
  final String tiletitle;
  final VoidCallback? onTap;
  const DrawerListTile({
    super.key,
    required this.iconname,
    required this.tiletitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(iconname, color: Colors.cyan),
      title: Text(
        tiletitle,
        style: const TextStyle(
          fontSize: 14,
          letterSpacing: 1,
          fontWeight: FontWeight.w700,
        ),
      ),
      onTap: onTap, 
      // Yahan har tile ka apna logic aayega
    );
  }
}