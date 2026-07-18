import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/screens/auth_screens/sign_up_Screen.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:e_commerse/widgets/custom_main_bottom.dart';
import 'package:e_commerse/widgets/custom_textFiled.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const String routName = '/LoginScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 90),
              Center(child: SvgPicture.asset(Assets.svg.routeLogo)),
              const SizedBox(height: 86),
              const Text(
                "Welcome Back To Route",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Text(
                "Please Log in with your mail",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 40),
              CustomTextfiled(
                color: Colors.white,
                hintText: 'Enter your email address',
                adressText: 'E-mail address',
              ),
              const SizedBox(height: 30),
              CustomTextfiled(
                color: Colors.white,
                suffixIcon: Icon(Icons.visibility_off),
                hintText: 'Enter your password',
                adressText: 'Password',
              ),
              const SizedBox(height: 16),
              Row(
                children: const [
                  Spacer(),
                  Text(
                    'Forgot password',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 55),
              CustomMainButton(text: 'Log In', onPressed: () {}),
              const SizedBox(height: 30),
              Center(
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(SignUpScreen.routName);
                  },
                  child: Text(
                    'Don’t have an account? Create Account',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
