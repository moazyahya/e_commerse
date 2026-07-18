import 'package:e_commerse/gen/assets.gen.dart';
import 'package:e_commerse/screens/main_layer_screen/tabs/Categories_tab.dart';
import 'package:e_commerse/screens/main_layer_screen/tabs/fav_tab.dart';
import 'package:e_commerse/screens/main_layer_screen/tabs/home_tab.dart';
import 'package:e_commerse/screens/main_layer_screen/tabs/profile_tab.dart';
import 'package:e_commerse/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MainLayerScreen extends StatefulWidget {
  const MainLayerScreen({super.key});
  static String routeName = '/MainLayerScreen';

  @override
  State<MainLayerScreen> createState() => _MainLayerScreenState();
}

class _MainLayerScreenState extends State<MainLayerScreen> {
  int currentIndex = 0;
  List<Widget> tabs = [HomeTab(), CategoriesTab(), FavTab(), ProfileTab()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      backgroundColor: Colors.white,
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          backgroundColor: AppColors.mainColor,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
            BottomNavigationBarItem(
              icon: currentIndex != 0
                  ? SvgPicture.asset(Assets.svg.homeIcon, width: 0, height: 20)
                  : SvgPicture.asset(
                      Assets.svg.homeIconSelc,
                      width: 30,
                      height: 30,
                    ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: currentIndex != 1
                  ? SvgPicture.asset(Assets.svg.menuIcon, width: 20, height: 20)
                  : SvgPicture.asset(
                      Assets.svg.menuIconSelc,
                      width: 30,
                      height: 30,
                    ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: currentIndex != 2
                  ? SvgPicture.asset(Assets.svg.favIcon, width: 20, height: 20)
                  : SvgPicture.asset(
                      Assets.svg.favIconSelc,
                      width: 30,
                      height: 30,
                    ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: currentIndex != 3
                  ? SvgPicture.asset(
                      Assets.svg.profileIcon,
                      width: 20,
                      height: 20,
                    )
                  : SvgPicture.asset(
                      Assets.svg.profileIconSelc,
                      width: 30,
                      height: 30,
                    ),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
