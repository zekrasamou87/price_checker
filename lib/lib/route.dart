import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:price_ckecker_app/lib/core/constant/routes.dart';
import 'package:price_ckecker_app/lib/core/middleware/my_middle_ware.dart';
import 'package:price_ckecker_app/lib/features/ScanQR/view/scan_qr_screen.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';
import 'package:price_ckecker_app/lib/features/language/view/change_language.dart';
import 'package:price_ckecker_app/lib/features/language/view/language.dart';
import 'package:price_ckecker_app/lib/features/on_bording/view/onboarding.dart';
import 'package:price_ckecker_app/lib/features/settings/view/settings.dart';
import 'package:price_ckecker_app/lib/features/splashscreen/splash_screen.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(
    name: "/",
    page: () => const SplashScreen(),
    middlewares: [MyMiddleWare()],
  ),
  GetPage(name: AppRoute.settings, page: () => SettingsPage()),
  GetPage(name: AppRoute.homescreen, page: () => HomeScreen()),
  GetPage(name: AppRoute.changelanguage, page: () => ChangeLanguage()),
  GetPage(name: AppRoute.language, page: () => const Language()),
  GetPage(name: AppRoute.splashscreen, page: () => const SplashScreen()),
  GetPage(name: AppRoute.onBoarding, page: () => const OnBoarding()),
  GetPage(name: AppRoute.scanqrscreeen, page: () => ScanQRScreen()),
];
