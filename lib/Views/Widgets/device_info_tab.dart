import 'package:flutter/material.dart';
import 'package:tyamo/Views/Features/Device%20specs/devicespecs.dart';
import 'package:tyamo/Views/Features/Deviceinfo/Battery%20Info/battery_info.dart';
import 'package:tyamo/Views/Features/Deviceinfo/General%20Info/general_info.dart';
import 'package:tyamo/Views/Features/Deviceinfo/Location%20Info/location_info.dart';
import 'package:tyamo/Views/Features/Deviceinfo/User%20Status/user_status.dart';

class DeviceInfoTabs extends StatelessWidget {
  const DeviceInfoTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Device Info'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'User Status'),
              Tab(text: 'General'),
              Tab(text: 'Battery'),
              Tab(text: 'Location'),
              Tab(text: 'Specs'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            UserStatus(),
            const GeneralInfo(),
            const BatteryInfo(),
            const LocationInfo(),
            const Devicespecs(),
          ],
        ),
      ),
    );
  }
}
