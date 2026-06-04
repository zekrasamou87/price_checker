import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/routes.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';
import '../../../core/constant/color.dart';
import '../../../core/constant/imageassets.dart';
import '../../../core/localization/change_local.dart';
import '../../home/home_screen.dart';

class ChangeLanguage extends GetView<LocaleController> {
  ChangeLanguage({super.key});
  MyServices myServices = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("changelanguage".tr),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        centerTitle: true,
        shadowColor: const Color.fromARGB(255, 88, 85, 224),
        elevation: 6,
        backgroundColor: AppColor.primaryColor,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => HomeScreen()),
                );
              },
            );
          },
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "language".tr,
              style: Theme.of(context).textTheme.headlineSmall,
            ), //Choose Language
            const SizedBox(height: 20),
            ListTile(
              title: Text(
                'arabic'.tr,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              leading: Radio(
                value: controller.options[0],
                groupValue: controller.currentOption,
                onChanged: (radioValue) {
                  print(radioValue);

                  controller.changeLang("ar");
                  Get.toNamed(AppRoute.homescreen);
                },
              ),
            ),

            ListTile(
              title: Text(
                'english'.tr,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              leading: Radio(
                value: controller.options[1],
                groupValue: controller.currentOption,
                onChanged: (radioValue) {
                  print(radioValue);

                  controller.changeLang("en");
                  Get.toNamed(AppRoute.homescreen);
                  ;
                },
              ),
            ),

            //   Text("language".tr,
            //       style: Theme.of(context)
            //           .textTheme
            //           .headlineSmall), //Choose Language
            //   const SizedBox(height: 20),
            //   InkWell(
            //       child: ListTile(
            //     title: Text("arabic".tr),
            //     leading: Container(
            //       height: 20,
            //       width: 20,
            //       decoration: const BoxDecoration(boxShadow: [
            //         BoxShadow(
            //           color: AppColor.primaryColor,
            //           blurRadius: 3,
            //         )
            //       ], shape: BoxShape.circle),
            //       child: CircleAvatar(
            //         radius: 30,
            //         backgroundColor:
            //             myServices.sharedPreferences.getString("lang") == "ar"
            //                 ? AppColor.primaryColor
            //                 : Colors.white,
            //         //  backgroundImage: AssetImage(AppImageAsset),
            //       ),
            //     ),
            //     onTap: () {
            //       controller.changeLang("ar");
            //       Get.toNamed(AppRoute.homescreen);
            //     },
            //   )),
            //   InkWell(
            //       child: ListTile(
            //     leading: Container(
            //       height: 20,
            //       width: 20,
            //       decoration: const BoxDecoration(
            //           color: AppColor.primaryColor,
            //           boxShadow: [
            //             BoxShadow(
            //               color: AppColor.primaryColor,
            //               blurRadius: 3,
            //             )
            //           ],
            //           shape: BoxShape.circle),
            //       child: CircleAvatar(
            //         radius: 30,
            //         backgroundColor:
            //             myServices.sharedPreferences.getString("lang") == "en"
            //                 ? AppColor.primaryColor
            //                 : Colors.white,
            //         // backgroundImage: AssetImage(AppImageAsset.english_logo),
            //       ),
            //     ),
            //     title: Text("english".tr),
            //     onTap: () {
            //       controller.changeLang("en");
            //       Get.toNamed(AppRoute.homescreen);
            //     },
            //   )),
          ],
        ),
      ),
    );
  }
}
