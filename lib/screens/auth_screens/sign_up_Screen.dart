import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:e_commerse/widgets/custom_main_bottom.dart';
import 'package:e_commerse/widgets/custom_textFiled.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  static const String routName = '/SignUpScreen';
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
              const SizedBox(height: 47),
              CustomTextfiled(
                color: Colors.white,
                hintText: 'Enter your full name',
                adressText: 'Full Name',
              ),
              const SizedBox(height: 30),
              CustomTextfiled(
                color: Colors.white,
                hintText: 'Enter your mobile no.',
                adressText: 'Mobile Number',
              ),
              const SizedBox(height: 30),
              CustomTextfiled(
                color: Colors.white,
                hintText: 'Enter your email address.',
                adressText: 'E-mail address',
              ),
              const SizedBox(height: 30),
              CustomTextfiled(
                color: Colors.white,
                suffixIcon: Icon(Icons.visibility_off),
                hintText: 'Enter your password',
                adressText: 'Password',
              ),
              const SizedBox(height: 56),

              CustomMainButton(text: 'Sign Up', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
