import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:circular_profile_avatar/circular_profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:getwidget/components/drawer/gf_drawer.dart';

import 'package:provider/provider.dart';
import 'package:tyamo/Controller/User%20Controller/user_controller.dart';
import 'package:tyamo/Views/Auth/login.dart';
import 'package:tyamo/Views/HomePage/dashboard.dart';
import 'package:tyamo/Views/HomePage/notification_screen.dart';
import 'package:tyamo/Views/Profile/profile.dart';
import 'package:tyamo/Views/Widgets/Homepage/drawer_list_tile.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<IconData> iconsList = [
    FontAwesomeIcons.circleUser,
    FontAwesomeIcons.house,
  ];
  int page = 1;
  PageController pageController = PageController(initialPage: 1);

  Widget pageViewSection() {
    return PageView(
      controller: pageController,
      onPageChanged: (value) {
        setState(() {
          page = value;
        });
      },
      children: [
        const Profile(),
        const Dashboard(),
        Container(color: Colors.blue),
        const Dashboard(),
        Container(color: Colors.green),
        Container(color: Colors.cyan),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final userController = Provider.of<UserController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: SizedBox(
          height: 110,
          width: 110,
          child: Image.asset(
            'assets/images/logo.jpg',
            filterQuality: FilterQuality.high,
            fit: BoxFit.fitHeight,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: Colors.deepPurple),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      drawer: GFDrawer(
        child: Column(
          children: [
            // Profile Section in Drawer
            Expanded(
              flex: 0,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 25,
                        ),
                        child: CircularProfileAvatar(
                          '',
                          backgroundColor: Colors.cyan,
                          borderColor: Colors.purple,
                          cacheImage: true,
                          elevation: 20,
                          radius: 40,
                          borderWidth: 1,
                          errorWidget: (context, url, error) {
                            return const Icon(Icons.face, size: 20);
                          },
                          onTap: () {
                            pageController.animateToPage(
                              0,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.linear,
                            );
                            Navigator.of(context).pop();
                          },
                          animateFromOldImageOnUrlChange: true,
                          placeHolder: (context, url) {
                            return Container(
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          },
                        ),
                      ),
                      const Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Naeem Akmal ',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            Text(
                              'naeemtts@gmail.com ',
                              textAlign: TextAlign.left,
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Premium Badge
            Expanded(
              flex: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: const BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.all(Radius.circular(50)),
                      ),
                      child: const Text(
                        "Premium",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Expanded(flex: 0, child: Divider()),
            // Drawer List Tiles
            Column(
              children: [
                const SizedBox(height: 20),
                DrawerListTile(
                  iconname: Icons.person,
                  tiletitle: 'Profile',
                  onTap: () {
                    pageController.animateToPage(
                      0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.linear,
                    );
                    Navigator.of(context).pop();
                  },
                ),
                DrawerListTile(
                  iconname: Icons.settings,
                  tiletitle: 'Settings',
                  onTap: () {
                    // Example: Settings screen navigation
                    Navigator.of(context).pop();
                    Navigator.pushNamed(context, '/settings');
                  },
                ),
                DrawerListTile(
                  iconname: Icons.feedback,
                  tiletitle: 'Feedback',
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.pushNamed(context, '/feedback');
                  },
                ),
                DrawerListTile(
                  iconname: Icons.info,
                  tiletitle: 'About',
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.pushNamed(context, '/about');
                  },
                ),
              ],
            ),
            // Logout Tile
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Divider(),
                    DrawerListTile(
                      iconname: Icons.logout,
                      tiletitle: 'Logout',
                      onTap: () async {
                        bool result = await userController.signout();
                        if (result) {
                          if (mounted) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => Login()),
                              (route) => false,
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Logout failed!"),
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: iconsList,
        activeIndex: page,
        activeColor: Colors.green,
        splashColor: Colors.grey,
        inactiveColor: Colors.black,
        gapLocation: GapLocation.none,
        leftCornerRadius: 32,
        rightCornerRadius: 32,
        splashSpeedInMilliseconds: 300,
        onTap: (p0) {
          setState(() {
            page = p0;
            pageController.animateToPage(
              p0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.linear,
            );
          });
        },
      ),
      body: pageViewSection(),
    );
  }
}
