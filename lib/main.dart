import 'package:flutter/material.dart';
import 'package:flutter_example/Flutter%20UI/Book%20App%20UI/Views/book_home_screen.dart' show BooksHome;
import 'package:flutter_example/Flutter%20UI/Burger%20App%20UI/View/burger_home_page.dart' show BurgerHomePage;
import 'package:flutter_example/Flutter%20UI/Coffee%20Shope%20App%20UI/View/coffee_shop_home_screen.dart' show CoffeeShopHomeScreen;
import 'package:flutter_example/Flutter%20UI/Ecommerce%20App%20UI/Screen/ecommerce_home_page.dart' show EcommerceHomePage;
import 'package:flutter_example/Flutter%20UI/Furniture%20App%20UI/View/furniture_home_page.dart' show FurnitureHomePage;
import 'package:flutter_example/Flutter%20UI/House%20Rent%20App%20UI/View/rent_house_home_screen.dart' show HouseRentHomeScreen;
import 'package:flutter_example/Flutter%20UI/Real%20Estate%20App%20UI/Views/home_screen_real_estate.dart' show HomeScreenRealEstate;
import 'package:flutter_example/Flutter%20UI/Travel%20App%20UI/View/travel_home_screen.dart' show TravelHomeScreen;
import 'package:flutter_example/Flutter%20UI/Universe%20UI/Screen/home_page.dart' show UniversHomePage;
import 'package:flutter_example/Flutter%20UI/X%20UI/View/x_home_page.dart' show XHomePage;
import 'package:flutter_example/Music%20Player/music_player_home.dart' show MusicPlayerUI;
import 'package:flutter_example/quiz/Screen/splash_screen.dart' show QuizSplashScreen;

void main() {
  runApp(const MyApp());
}

// This widget is the root of your application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TravelHomeScreen(),
    );
  }
}





// theme: ThemeData(
//   appBarTheme: const AppBarTheme(
//     backgroundColor: kbackgroundColor,
//   ),
//   scaffoldBackgroundColor: kbackgroundColor,
//   colorScheme: ColorScheme.fromSeed(seedColor: kprimaryColor),
//   useMaterial3: true,
// ),

// Widget build(BuildContext context) {
//   return MultiProvider(
//     providers: [
//       ChangeNotifierProvider(
//         create: (context) => CartProvider(),
//       ),
//     ],
//     child: const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: AppOnBoardPage(),
//     ),
//   );
// }