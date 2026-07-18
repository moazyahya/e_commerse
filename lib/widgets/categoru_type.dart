import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CategoruType extends StatelessWidget {
  final String imagePath;
  final String text;

  const CategoruType({super.key, required this.imagePath, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset(imagePath, width: 100, height: 100),
        ),
        Text(
          text,
          style: TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
