import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/routes.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';
import 'package:price_ckecker_app/lib/data/datasource/static/static.dart';

abstract class OnBoardingController extends GetxController {
  next();
  onPageChanged(int index);
  skip();
}

class OnBoardingControllerImp extends OnBoardingController {
  late PageController pageController;
  MyServices myServices = Get.find();

  int currentPage = 0;

  @override
  next() {
    currentPage++;

    if (currentPage > onBoardingList.length - 1) {
      // Get.offAllNamed(AppRoute.homescreen);

      if (myServices.sharedPreferences.getString("serverName") != null &&
          myServices.sharedPreferences.getString("port") != null &&
          myServices.sharedPreferences.getString("databaseName") != null &&
          myServices.sharedPreferences.getString("priceType") != null) {
        Get.offAllNamed(AppRoute.homescreen);
      } else {
        Get.offAllNamed(AppRoute.scanqrscreeen);
      }

      //     ? Language()
      //     : (myServices.sharedPreferences.getString("serverName") !=
      //                 null &&
      //             myServices.sharedPreferences.getString("port") !=
      //                 null &&
      //             myServices.sharedPreferences
      //                     .getString("databaseName") !=
      //                 null &&
      //             myServices.sharedPreferences.getString("priceType") !=
      //                 null)
      //         ? HomeScreen()
      //         : ScanQRScreen(),
    } else {
      pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  onPageChanged(int index) {
    currentPage = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

  @override
  skip() {
    Get.offAllNamed(AppRoute.homescreen);
  }
}
