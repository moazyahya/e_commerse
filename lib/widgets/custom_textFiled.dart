import 'package:e_commerse/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextfiled extends StatelessWidget {
  final String hintText;
  final String adressText;
  final Widget? suffixIcon;
  final Color color;
  const CustomTextfiled({
    super.key,
    required this.hintText,
    required this.adressText,
    this.suffixIcon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          adressText,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w500,
            fontSize: 18,
          ),
        ),
        SizedBox(height: 24),
        TextField(
          cursorColor: AppColors.mainColor,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.mainColor),
              borderRadius: BorderRadius.circular(15),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.mainColor),
              borderRadius: BorderRadius.circular(15),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(15),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(15),
            ),
            hint: Text(hintText),
            hintStyle: TextStyle(
              color: AppColors.textColor,
              fontSize: 18,
              fontWeight: FontWeight.w200,
            ),

            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
