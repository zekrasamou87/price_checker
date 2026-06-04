import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';
import 'package:price_ckecker_app/lib/data/datasource/static/static.dart';
import 'package:price_ckecker_app/lib/features/ScanQR/view/scan_qr_screen.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/default_button.dart';
import 'package:price_ckecker_app/lib/features/on_bording/controller/onbording_controller.dart';
import 'package:price_ckecker_app/lib/features/on_bording/widgets/dotcontroller.dart';

class CustomSliderOnBoarding extends GetView<OnBoardingControllerImp> {
  CustomSliderOnBoarding({Key? key}) : super(key: key);
  MyServices myServices = Get.find();
  OnBoardingControllerImp controllerImp = Get.put(OnBoardingControllerImp());
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemCount: onBoardingList.length,
      itemBuilder:
          (context, i) => SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  onBoardingList[i].title!,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                Image.asset(
                  onBoardingList[i].image!,
                  width: 200,
                  height: 230,
                  fit: BoxFit.fill,
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Text(
                    onBoardingList[i].body!,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                SizedBox(height: 16),
                const CustomDotControllerOnBoarding(),
                //   const Spacer(flex: 2),
                SizedBox(height: 16),
                DefaultButton(
                  onTap: () {
                    controllerImp.next();
                  },
                  text: "continue".tr,
                ),
                SizedBox(height: 4),
                InkWell(
                  onTap: () {
                    if (myServices.sharedPreferences.getString("serverName") !=
                            null &&
                        myServices.sharedPreferences.getString("port") !=
                            null &&
                        myServices.sharedPreferences.getString(
                              "databaseName",
                            ) !=
                            null &&
                        myServices.sharedPreferences.getString("priceType") !=
                            null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (builder) => HomeScreen()),
                      );
                    } else
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (builder) => ScanQRScreen()),
                      );
                  },
                  child: Text(
                    "skip".tr,
                    style: TextStyle(
                      color: AppColor.secondaryColor,
                      fontSize: 16,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
