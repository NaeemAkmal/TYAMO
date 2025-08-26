import 'package:flutter/material.dart';

import 'package:tyamo/mood/mood_history.dart';
import 'package:tyamo/mood/mood_stat.dart';
import 'package:tyamo/mood/mood_today.dart';

class MoodTabs extends StatelessWidget {
  const MoodTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mood'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Today'),
              Tab(text: 'History'),
              Tab(text: 'Stats'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [MoodToday(), MoodHistory(), MoodStats()],
        ),
      ),
    );
  }
}
