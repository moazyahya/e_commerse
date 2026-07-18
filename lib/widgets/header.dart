import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/screens/pages/cart_page.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // final screenHeight = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(Assets.images.routeLogo.path),
        SizedBox(height: 18),
        Row(
          children: [
            SizedBox(
              height: 50,
              width: screenWidth * 0.8,
              child: TextField(
                cursorColor: AppColors.mainColor,

                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: AppColors.mainColor),
                  hint: Text('what do you search for?'),
                  hintStyle: TextStyle(
                    color: Color(0xff06004F),
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: AppColors.mainColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: AppColors.mainColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: AppColors.mainColor),
                  ),
                ),
              ),
            ),
            Spacer(),
            InkWell(
              onTap: () {
                Navigator.of(context).pushNamed(CartPage.routeName);
              },
              child: SvgPicture.asset(Assets.svg.cartIcon),
            ),
          ],
        ),
      ],
    );
  }
}
