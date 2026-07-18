import 'package:e_commerse/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ProductsDiscount extends StatelessWidget {
  final int disNumder;
  final String productType;
  final String imagePath;
  final int productCount;
  const ProductsDiscount({
    super.key,
    required this.disNumder,
    required this.productType,
    required this.imagePath,
    required this.productCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
        child: Column(
          crossAxisAlignment: productCount == 0
              ? CrossAxisAlignment.start
              : (productCount == 2)
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.end,
          children: [
            Text(
              productCount == 2 ? '' : 'UP TO',
              style: TextStyle(
                color: productCount == 0 ? AppColors.mainColor : Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "$disNumder%",
                    style: TextStyle(
                      color: productCount == 0
                          ? AppColors.mainColor
                          : (productCount == 2)
                          ? AppColors.mainColor
                          : Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: "OFF",
                    style: TextStyle(
                      color: productCount == 0
                          ? AppColors.mainColor
                          : (productCount == 2)
                          ? AppColors.mainColor
                          : Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              productType,
              style: TextStyle(
                color: productCount == 0
                    ? AppColors.mainColor
                    : (productCount == 2)
                    ? AppColors.mainColor
                    : Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: AppColors.mainColor,
              ),

              onPressed: () {},
              child: Text(
                'Shop Now',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
