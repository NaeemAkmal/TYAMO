import 'package:flutter/material.dart';

class HoroscopeScreen extends StatelessWidget {
  const HoroscopeScreen({super.key});

  final List<Map<String, String>> horoscopes = const [
    {"sign": "Aries", "today": "Take risks today!"},
    {"sign": "Taurus", "today": "Relax and recharge."},
    {"sign": "Gemini", "today": "Express yourself."},
    {"sign": "Cancer", "today": "Family brings joy."},
    {"sign": "Leo", "today": "Show your courage."},
    {"sign": "Virgo", "today": "Focus on details."},
    {"sign": "Libra", "today": "Balance is key."},
    {"sign": "Scorpio", "today": "Be passionate."},
    {"sign": "Sagittarius", "today": "Adventure calls."},
    {"sign": "Capricorn", "today": "Work hard."},
    {"sign": "Aquarius", "today": "Think different."},
    {"sign": "Pisces", "today": "Dream big!"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Horoscopes")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: horoscopes.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            leading: CircleAvatar(child: Text(horoscopes[index]["sign"]![0])),
            title: Text(horoscopes[index]["sign"]!),
            subtitle: Text(horoscopes[index]["today"]!),
          ),
        ),
      ),
    );
  }
}