import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/screens/pages/product_details_page.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:e_commerse/widgets/categoru_type.dart';
import 'package:e_commerse/widgets/header.dart';
import 'package:e_commerse/widgets/product_frame.dart';
import 'package:e_commerse/widgets/products_discount.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int currentIndex = 0;
  List categories = [
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
    CategoruType(
      imagePath: Assets.images.cat1.path,
      text: 'Women’s \n fashion',
    ),
  ];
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
                Header(),
                SizedBox(
                  height: 210,
                  child: Stack(
                    children: [
                      PageView(
                        onPageChanged: (value) {
                          setState(() {
                            currentIndex = value;
                          });
                        },
                        children: [
                          ProductsDiscount(
                            productCount: 0,
                            disNumder: 25,
                            productType: 'For all Headphones \n & AirPods',
                            imagePath: Assets.images.image1.path,
                          ),
                          ProductsDiscount(
                            productCount: 1,
                            disNumder: 30,
                            productType: 'or all Makeup \n & Skincare',
                            imagePath: Assets.images.image2.path,
                          ),
                          ProductsDiscount(
                            productCount: 2,
                            disNumder: 20,
                            productType: 'For Laptops \n & Mobiles',
                            imagePath: Assets.images.image3.path,
                          ),
                        ],
                      ),
                      Positioned(
                        bottom: 20,
                        left: 150,
                        child: Row(
                          children: [
                            for (int i = 0; i < 3; i++)
                              AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: i == currentIndex
                                      ? AppColors.mainColor
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'Categories',
                      style: TextStyle(
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'view all',
                      style: TextStyle(
                        color: AppColors.textColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 300,
                  child: GridView.builder(
                    scrollDirection: Axis.vertical,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 16,
                      mainAxisExtent: 144,
                      mainAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) => categories[index],
                    itemCount: 8,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'Home Appliance',
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 215,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 16),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(ProductPage.routrName);
                      },
                      child: ProductFrame(
                        productImage: Assets.images.product1.path,
                        productName: 'Washing Machine',
                        productPrice: 1000,
                        productRate: '4.7',
                      ),
                    ),
                    itemCount: 5,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'New Arrival ',
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 215,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 16),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(ProductPage.routrName);
                      },
                      child: ProductFrame(
                        productImage: Assets.images.product2.path,
                        productName: 'Makeup Palleted',
                        productPrice: 2000,
                        productRate: '4.9',
                      ),
                    ),
                    itemCount: 5,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'Smart Watch ',
                  style: TextStyle(
                    color: AppColors.textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 215,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 16),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(ProductPage.routrName);
                      },
                      child: ProductFrame(
                        productImage: Assets.images.product3.path,
                        productName: 'Xiaomi Redmi Watch 2 Lite 5ATM ....',
                        productPrice: 2000,
                        productRate: '4.9',
                      ),
                    ),
                    itemCount: 5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
