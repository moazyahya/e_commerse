import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:e_commerse/widgets/cart_product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CartPage extends StatelessWidget {
  static String routeName = " */CartScreen";
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Cart',
          style: TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: AppColors.mainColor),
        ),
        actions: [
          Icon(Icons.search, color: AppColors.mainColor),
          SizedBox(width: 10),
          SvgPicture.asset(
            Assets.svg.cartIcon,
            colorFilter: ColorFilter.mode(AppColors.mainColor, BlendMode.srcIn),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CartProduct(
              text: 'Nike Air Jordon',
              color: 'black',
              price: '3,500',
              size: 40,
              imagePath: Assets.images.product1.path,
            ),
          ],
        ),
      ),
    );
  }
}
