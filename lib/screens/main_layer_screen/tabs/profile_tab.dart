import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:e_commerse/widgets/custom_textFiled.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(Assets.images.routeLogo.path),
                SizedBox(height: 24),
                Text(
                  "Welcome, Mohamed",
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "mohamed.N@gmail.com",
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w300,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 30),
                CustomTextfiled(
                  suffixIcon: Icon(
                    Icons.edit,
                    color: AppColors.textColor,
                    size: 20,
                  ),
                  color: AppColors.textColor,
                  hintText: 'Mohamed Mohamed Nabil',
                  adressText: "Your full name",
                ),
                SizedBox(height: 20),
                CustomTextfiled(
                  suffixIcon: Icon(
                    Icons.edit,
                    color: AppColors.textColor,
                    size: 20,
                  ),
                  color: AppColors.textColor,
                  hintText: 'mohamed.N@gmail.com',
                  adressText: "Your E-mail",
                ),
                SizedBox(height: 20),
                CustomTextfiled(
                  suffixIcon: Icon(
                    Icons.edit,
                    color: AppColors.textColor,
                    size: 20,
                  ),
                  color: AppColors.textColor,
                  hintText: '*******************',
                  adressText: "Your password",
                ),
                SizedBox(height: 20),
                CustomTextfiled(
                  suffixIcon: Icon(
                    Icons.edit,
                    color: AppColors.textColor,
                    size: 20,
                  ),
                  color: AppColors.textColor,
                  hintText: '01122118855',
                  adressText: "Your mobile number",
                ),
                SizedBox(height: 20),
                CustomTextfiled(
                  suffixIcon: Icon(
                    Icons.edit,
                    color: AppColors.textColor,
                    size: 20,
                  ),
                  color: AppColors.textColor,
                  hintText: '6th October, street 11.....',
                  adressText: "Your Address",
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
