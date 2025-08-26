import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:rounded_loading_button_plus/rounded_loading_button.dart';
import 'package:provider/provider.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tyamo/Controller/User%20Controller/user_controller.dart';
import 'package:tyamo/Interfaces/Auth/login_services.dart';
import 'package:tyamo/Views/Auth/register.dart';
import 'package:tyamo/Views/HomePage/homepage.dart' show Homepage;
import 'package:tyamo/Views/Widgets/Auth/auth_heading.dart';
import 'package:tyamo/Views/Widgets/Auth/auth_textfield.dart';

class Login extends StatelessWidget {
  Login({super.key});
  final RoundedLoadingButtonController _btnController =
      RoundedLoadingButtonController();
  final LoginServices loginServices = LoginServices();

  @override
  Widget build(BuildContext context) {
    loginServices.emailController.text = "naeem14@gmail.com";
    loginServices.passwordController.text = "123456";

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tyamo",
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xff000221),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            children: [
              AuthHeading(
                maintext: "Sign in to",
                fontsize: 16.sp,
                logo: 'assets/images/logos.jpg',
                logosize: 18.sp,
                subtext: "to connect with \nyour partner",
              ),
              AuthTextfield(
                controller: loginServices.emailController,
                icon: Icons.alternate_email,
                keyboardtype: TextInputType.emailAddress,
                labeltext: "Email",
                obsecuretext: false,
                sizeall: 15.sp,
              ),
              const SizedBox(height: 15),
              AuthTextfield(
                controller: loginServices.passwordController,
                icon: Icons.password_outlined,
                keyboardtype: TextInputType.text,
                labeltext: "Password",
                obsecuretext: true,
                sizeall: 15.sp,
              ),
              const SizedBox(height: 10),
              Hero(
                tag: "AUTH",
                child: RoundedLoadingButton(
                  width: 600,
                  borderRadius: 10,
                  controller: _btnController,
                  color: const Color(0xff00c1AA),
                  onPressed: () async {
                    bool result =
                        await Provider.of<UserController>(
                          context,
                          listen: false,
                        ).loginUser(
                          loginServices.emailController.text,
                          loginServices.passwordController.text,
                        );
                    if (result) {
                      _btnController.success();
                      Navigator.pushReplacement(
                        context,
                        PageTransition(
                          type: PageTransitionType.fade,
                          child: Homepage(),
                        ),
                      );
                    } else {
                      _btnController.error();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Login failed! Check credentials."),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 10, 4, 4),
                      fontWeight: FontWeight.w100,
                      fontSize: 15.sp,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(
                      color: const Color.fromARGB(247, 128, 126, 126),
                      fontWeight: FontWeight.w100,
                      fontSize: 15.sp,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageTransition(
                          type: PageTransitionType.fade,
                          child: Register(),
                        ),
                      );
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 12, 73, 195),
                        fontWeight: FontWeight.w100,
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
