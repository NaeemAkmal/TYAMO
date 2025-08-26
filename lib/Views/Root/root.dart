import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tyamo/Controller/User%20Controller/user_controller.dart';
import 'package:tyamo/Views/Auth/login.dart';
import 'package:tyamo/Views/Auth/splash_loader_animation.dart';
import 'package:tyamo/Views/HomePage/homepage.dart' show Homepage;

enum AuthStatus { authenticating, notLoggedIn, loggedInHome }

class Root extends StatelessWidget {
  AuthStatus authStatus = AuthStatus.authenticating;

  Root({super.key});

  @override
  Widget build(BuildContext context) {
    UserController userController = Provider.of<UserController>(
      context,
      listen: true,
    );

    return FutureBuilder(
      future: null,
      builder: (context, snapshot) {
        if (userController.currentuser.uid == null) {
          authStatus = AuthStatus.notLoggedIn;
        } else {
          authStatus = AuthStatus.loggedInHome;
        }
        switch (authStatus) {
          case AuthStatus.authenticating:
            return const SplashLoaderAnimation();
          case AuthStatus.notLoggedIn:
            return Login();
          case AuthStatus.loggedInHome:
            return const Homepage();
          default:
            return const SplashLoaderAnimation();
        }
      },
    );
  }
}
