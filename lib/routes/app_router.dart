import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sparkle_smart/features/Crackers_categories_screens/crackers_categoriesMain_screen.dart' show ProductDetailScreen;
import 'package:sparkle_smart/features/Dashboard/dashboard_Main.dart' show DashBoardScreen;
import 'package:sparkle_smart/features/Gift_Boxes_scheme/gift_boxes_schemeMainScreen.dart' show GiftBoxesSchemeScreen;
import 'package:sparkle_smart/features/Login/home_screen.dart';
import 'package:sparkle_smart/features/Product_Category/crackerscategories.dart' show ProductGridScreen;
import 'package:sparkle_smart/features/SignUp/signup_Main_screen.dart' show SignupMainScreen;
import '../features/splash/splash_screen.dart';

part 'app_router.gr.dart'; // This should be the only part directive in this file.

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({super.navigatorKey});

  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true), // Initial splash
        CustomRoute(
          page: LoginRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeft,
          duration: Duration(milliseconds: 300),
        ),
        CustomRoute(
          page: SignupMainRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeft,
          duration: Duration(milliseconds: 300),
        ),
        CustomRoute(
          page: DashBoardRoute.page,
          transitionsBuilder: TransitionsBuilders.zoomIn,
          duration: Duration(milliseconds: 300),
        ),
        CustomRoute(
          page: ProductGridRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeft,
          duration: Duration(milliseconds: 300),
        ),
         CustomRoute(
          page: GiftBoxesSchemeRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeft,
          duration: Duration(milliseconds: 300),
        ),
        CustomRoute(
          page: ProductDetailRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeft,
          duration: Duration(milliseconds: 300),
        ),
      ];
}
