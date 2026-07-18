import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/widgets/fav_product.dart';
import 'package:e_commerse/widgets/header.dart';
import 'package:flutter/material.dart';

class FavTab extends StatelessWidget {
  const FavTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 24,
            children: [
              Header(),

              FavProduct(
                text: "Nike Air Jordon",
                textcolor: 'black color',
                price: '1,200',
                imagePath: Assets.images.product4.path,
              ),
              FavProduct(
                text: "Nike Air Jordon",
                textcolor: 'black color',
                price: '1,200',
                imagePath: Assets.images.product4.path,
              ),
              FavProduct(
                text: "Nike Air Jordon",
                textcolor: 'black color',
                price: '1,200',
                imagePath: Assets.images.product4.path,
              ),
              FavProduct(
                text: "Nike Air Jordon",
                textcolor: 'black color',
                price: '1,200',
                imagePath: Assets.images.product4.path,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
