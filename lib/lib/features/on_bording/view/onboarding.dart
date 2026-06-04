import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/core/constant/imageassets.dart';
import 'package:price_ckecker_app/lib/features/on_bording/controller/onbording_controller.dart';
import 'package:price_ckecker_app/lib/features/on_bording/widgets/customslider.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    OnBoardingControllerImp controllerImp = Get.put(OnBoardingControllerImp());
    //   Get.put(LocaleController());
    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.blue,
        elevation: 5,
        backgroundColor: AppColor.primaryColor,
        title: Text("welcome".tr, style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(AppImageAsset.small_logo),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          children: [
            Expanded(flex: 2, child: CustomSliderOnBoarding()),

            // Expanded(
            //     flex: 2,
            //     child: Column(
            //       children: [
            //         const CustomDotControllerOnBoarding(),
            //         const Spacer(flex: 2),
            //         CustomButtonOnBoarding(
            //           text: "continue".tr,
            //           color: AppColor.primaryColor,
            //           onPressed: () {
            //             controllerImp.next();
            //           },
            //         ),
            //         CustomButtonOnBoarding(
            //           text: "skip".tr,
            //           color: AppColor.secondaryColor,
            //           onPressed: () {
            //             controllerImp.skip();
            //           },
            //         ),
            //       ],
            //     ))
          ],
        ),
      ),
    );
  }
}
