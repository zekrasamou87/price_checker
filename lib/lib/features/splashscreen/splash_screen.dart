import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/imageassets.dart';
import 'package:price_ckecker_app/lib/features/ScanQR/view/scan_qr_screen.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';
import 'package:price_ckecker_app/lib/features/language/view/language.dart';

import '../../core/services/services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  MyServices myServices = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSplashScreen(
        duration: 2000,
        //   splash: Icons.home,
        splash: Center(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImageAsset.logo),
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
            //  child: Image.asset('assets/images/logo.gif'),
          ),
        ),
        //  nextScreen:Language(),
        nextScreen:
            myServices.sharedPreferences.getString("lang") == null
                ? Language()
                : (myServices.sharedPreferences.getString("serverName") !=
                        null &&
                    myServices.sharedPreferences.getString("port") != null &&
                    myServices.sharedPreferences.getString("databaseName") !=
                        null &&
                    myServices.sharedPreferences.getString("priceType") != null)
                ? HomeScreen()
                : ScanQRScreen(),
        splashTransition: SplashTransition.scaleTransition,
        splashIconSize: 200,
        //  pageTransitionType: PageTransitionType.scale,
        backgroundColor: Colors.white,
      ),
    );
  }
}
