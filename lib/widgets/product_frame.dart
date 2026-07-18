import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductFrame extends StatelessWidget {
  final String productName;
  final String productRate;
  final int productPrice;
  final String productImage;
  const ProductFrame({
    super.key,
    required this.productName,
    required this.productRate,
    required this.productPrice,
    required this.productImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xff004182)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.only(
                topRight: Radius.circular(16),
                topLeft: Radius.circular(16),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    productImage,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 120,
                  ),
                  Positioned(
                    left: 120,
                    top: 5,
                    right: 9,
                    child: SvgPicture.asset(Assets.svg.favIconSelc),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(7.0),
            child: Text(
              maxLines: 2,
              productName,
              style: TextStyle(
                color: AppColors.textColor,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Text(
                  "Review ( $productRate ) ",
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                SizedBox(width: 14),
                SvgPicture.asset(Assets.svg.rateIcon),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(7.0),
            child: Row(
              children: [
                Text(
                  "EGP $productPrice",
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                Spacer(),
                SvgPicture.asset(Assets.svg.addIcon),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
