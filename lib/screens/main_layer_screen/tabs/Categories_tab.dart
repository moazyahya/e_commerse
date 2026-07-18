import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/models/category_model.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:e_commerse/widgets/categore_info.dart';
import 'package:e_commerse/widgets/header.dart';
import 'package:flutter/material.dart';

class CategoriesTab extends StatefulWidget {
  const CategoriesTab({super.key});

  @override
  State<CategoriesTab> createState() => _CategoriesTabState();
}

class _CategoriesTabState extends State<CategoriesTab> {
  int selectedIndex = 0;
  final List<CategoryModel> categories = [
    CategoryModel(
      title: "Men's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "T-shirts", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shorts", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Jeans", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Pants", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Footwear", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Suits", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Watches", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Bags", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Eyewear", image: Assets.images.tshirtPhoto.path),
      ],
    ),

    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
    CategoryModel(
      title: "Women's Fashion",
      banner: Assets.images.mensPhoto.path,
      items: [
        CategoryItem(name: "Dresses", image: Assets.images.tshirtPhoto.path),
        CategoryItem(name: "Shoes", image: Assets.images.tshirtPhoto.path),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Header(),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 0.39 * width,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: const Color(0xffDBE4ED),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          categoryType('Men’s Fashion', 0),
                          categoryType('Women’s Fashion', 1),
                          categoryType('Skincare', 2),
                          categoryType('Beauty', 3),
                          categoryType('Headphones', 4),
                          categoryType('Cameras', 5),
                          categoryType('Laptops & \n Electronics', 6),
                          categoryType('Baby & Toys', 7),
                        ],
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(child: buildCategoryInfo()),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InkWell categoryType(String title, int index) {
    final bool isSelected = selectedIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        width: double.infinity,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(index == 0 ? 10 : 0),
            topRight: Radius.circular(index == 0 ? 10 : 0),
            bottomLeft: Radius.circular(index == 7 ? 10 : 0),
            bottomRight: Radius.circular(index == 7 ? 10 : 0),
          ),
          color: isSelected ? Colors.white : const Color(0xffF5F7FA),
        ),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            children: [
              const SizedBox(width: 10),

              /// Indicator
              isSelected
                  ? Container(
                      width: 7,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.mainColor,
                        borderRadius: BorderRadius.circular(25),
                      ),
                    )
                  : const SizedBox(width: 7),

              const SizedBox(width: 10),

              Text(
                title,
                style: TextStyle(
                  color: isSelected ? AppColors.mainColor : AppColors.textColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCategoryInfo() {
    return CategoreInfo(category: categories[selectedIndex]);
  }
}
