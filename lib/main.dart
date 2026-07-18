import 'package:e_commerse/screens/auth_screens/login_screen.dart';
import 'package:e_commerse/screens/auth_screens/sign_up_Screen.dart';
import 'package:e_commerse/screens/pages/cart_page.dart';
import 'package:e_commerse/screens/main_layer_screen/main_layer_screen.dart';
import 'package:e_commerse/screens/pages/product_details_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SignUpScreen.routName: (context) => SignUpScreen(),
        LoginScreen.routName: (context) => LoginScreen(),
        MainLayerScreen.routeName: (context) => MainLayerScreen(),
        ProductPage.routrName: (context) => ProductPage(),
        CartPage.routeName: (context) => CartPage(),
      },
      initialRoute: MainLayerScreen.routeName,
    );
  }
}
