import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/controller/checker_settings_controller.dart';
import 'package:price_ckecker_app/lib/controller/homescreen_controller.dart';
import 'package:price_ckecker_app/lib/features/checker_settings/controller/loading_controller.dart';
import 'package:price_ckecker_app/lib/features/checker_settings/loading_screen.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';

import '../settings/controller/settings_controller.dart';
import '../../core/class/statusrequest.dart';
import '../../core/constant/color.dart';
import '../../core/constant/imageassets.dart';
import '../settings/widgets/settingsbutton.dart';

class SettingsCheckerPage extends StatelessWidget {
  SettingsCheckerPage({super.key});
  List<String> options = ["Camera", "Barcode", "Name"];
  SettingsController settingsControllerImp = Get.find();
  CheckerSettingsController controller = Get.find();
  HomeScreenControllerImp homeController = Get.find();
  LoadingController loadingController = Get.put(LoadingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("checker_settings".tr),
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
                homeController.itemsList = [];
                homeController.clearItemData();
                homeController.getNameData();
                //  Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => HomeScreen()),
                );
                // Navigator.pushAndRemoveUntil(
                //   context,
                //   MaterialPageRoute(builder: (builder) => HomeScreen()),
                //   (route) => false,
                // );
              },
            );
          },
        ),
      ),
      body: GetBuilder<CheckerSettingsController>(
        init: CheckerSettingsController(),
        builder: (controller) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "connection_type".tr,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColor.primaryColor,
                    ),
                  ), //Choose Language

                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:
                          controller.onLine
                              ? AppColor.primaryColor
                              : Colors.white,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: InkWell(
                      child: ListTile(
                        title: Text(
                          "online".tr,
                          style:
                              controller.onLine
                                  ? TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  )
                                  : Theme.of(context).textTheme.titleMedium,
                        ),
                        leading: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.primaryColor,
                                blurRadius: 3,
                              ),
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(AppImageAsset.online),
                          ),
                        ),
                        onTap: () {
                          controller.connectionOnline(true);
                          print(controller.onLine);
                        },
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:
                          !controller.onLine
                              ? AppColor.primaryColor
                              : Colors.white,
                    ),
                    child: InkWell(
                      child: ListTile(
                        leading: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.primaryColor,
                                blurRadius: 3,
                              ),
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: const CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(AppImageAsset.offline),
                          ),
                        ),
                        title: Text(
                          "offline".tr,
                          style:
                              !controller.onLine
                                  ? TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  )
                                  : Theme.of(context).textTheme.titleMedium,
                        ),
                        onTap: () {
                          controller.connectionOnline(false);
                          print(controller.onLine);
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 10,
                    ),
                    child: ListView(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      primary: false,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                                  !controller.onLine
                                      ? AppColor.primaryColor
                                      : Colors.white,
                            ),
                            child: SettingsButton(
                              onTap:
                                  !controller.onLine
                                      ? () {
                                        loadingController.initValues();
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (builder) =>
                                                    LoadingItemsScreen(),
                                          ),
                                        );

                                        if (controller.statusRequest ==
                                            StatusRequest.offlinefailure) {
                                          controller.updateStatusRequest(
                                            StatusRequest.none,
                                          );
                                          Get.defaultDialog(
                                            textConfirm: "ok".tr,
                                            onConfirm: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder:
                                                      (builder) =>
                                                          SettingsCheckerPage(),
                                                ),
                                              );
                                            },
                                            confirmTextColor: Colors.white,
                                            buttonColor: Colors.red,
                                            barrierDismissible: false,
                                            radius: 50,
                                            title: "error".tr,
                                            titleStyle: TextStyle(
                                              color: Colors.red,
                                            ),
                                            content: Column(
                                              children: [
                                                Icon(
                                                  Icons
                                                      .connect_without_contact_outlined,
                                                ),
                                                Text("no_iternet".tr),
                                              ],
                                            ),
                                          );
                                        }
                                        if (controller.statusRequest ==
                                            StatusRequest.serverfailure) {
                                          controller.updateStatusRequest(
                                            StatusRequest.none,
                                          );
                                          Get.defaultDialog(
                                            textConfirm: "ok".tr,
                                            onConfirm: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder:
                                                      (builder) =>
                                                          SettingsCheckerPage(),
                                                ),
                                              );
                                            },
                                            confirmTextColor: Colors.white,
                                            buttonColor: Colors.red,
                                            barrierDismissible: false,
                                            radius: 50,
                                            title: "error".tr,
                                            titleStyle: TextStyle(
                                              color: Colors.red,
                                            ),
                                            content: Column(
                                              children: [
                                                Icon(
                                                  Icons
                                                      .connect_without_contact_outlined,
                                                ),
                                                Text("noconnection".tr),
                                              ],
                                            ),
                                          );
                                        }
                                      }
                                      : null,
                              text: "all_itemes".tr,
                              textColor:
                                  !controller.onLine
                                      ? Colors.white
                                      : AppColor.primaryColor,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                                  !controller.onLine
                                      ? AppColor.primaryColor
                                      : Colors.white,
                            ),
                            child: SettingsButton(
                              onTap: !controller.onLine ? () {} : null,
                              text: "edited_items".tr,
                              textColor:
                                  !controller.onLine
                                      ? Colors.white
                                      : AppColor.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Text(
                    "checker_type".tr,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColor.primaryColor,
                    ),
                  ), //Choose Language

                  ListTile(
                    title: Text(
                      'camera'.tr,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    leading: Radio(
                      value: options[0],
                      groupValue: controller.currentOption,
                      onChanged: (radioValue) {
                        print(radioValue);
                        controller.setCamera(radioValue!);
                        homeController.clearItemData();
                      },
                    ),
                  ),

                  ListTile(
                    title: Text(
                      'barcode'.tr,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    leading: Radio(
                      value: options[1],
                      groupValue: controller.currentOption,
                      onChanged: (radioValue) {
                        print(radioValue);
                        controller.setCamera(radioValue!);

                        homeController.clearItemData();
                      },
                    ),
                  ),

                  ListTile(
                    title: Text(
                      'name'.tr,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    leading: Radio(
                      value: options[2],
                      groupValue: controller.currentOption,
                      onChanged: (radioValue) {
                        print(radioValue);
                        controller.setCamera(radioValue!);

                        homeController.clearItemData();
                        homeController.getAllItemsFormApi();
                      },
                    ),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 8),
                  //   child: Row(
                  //     children: [
                  //       Text("choose_price_font_color".tr,
                  //           style: Theme.of(context).textTheme.titleMedium),
                  //       SizedBox(
                  //         width: 20,
                  //       ),
                  //       DefaultButton(
                  //         onTap: () {
                  //           showDialog(
                  //             context: context,
                  //             builder: (BuildContext context) {
                  //               return AlertDialog(
                  //                 title: Text('pick_color'.tr),
                  //                 content: SingleChildScrollView(
                  //                   // child: ColorPicker(
                  //                   //   pickerColor: Colors.red,
                  //                   //   onColorChanged: (Color color) {},
                  //                   // ),
                  //                   // Use Material color picker:
                  //                   //
                  //                   // child: MaterialPicker(
                  //                   //   pickerColor: pickerColor,
                  //                   //   onColorChanged: changeColor,
                  //                   //   showLabel: true, // only on portrait mode
                  //                   // ),
                  //                   //
                  //                   // Use Block color picker:
                  //                   //
                  //                   child: BlockPicker(
                  //                     pickerColor: AppColor.primaryColor,
                  //                     onColorChanged: (Color color) {
                  //                       controller.setpriceFontColor(color);
                  //                     },
                  //                   ),
                  //                   //
                  //                   // child: MultipleChoiceBlockPicker(
                  //                   //   pickerColors: currentColors,
                  //                   //   onColorsChanged: changeColors,
                  //                   // ),
                  //                 ),
                  //                 actions: <Widget>[
                  //                   ElevatedButton(
                  //                     child: Text('ok'.tr),
                  //                     onPressed: () {
                  //                       Navigator.of(context).pop();
                  //                     },
                  //                   ),
                  //                 ],
                  //               );
                  //             },
                  //           );
                  //         },
                  //         text: "",
                  //         width: 40,
                  //         //color: controller.priceFontColor!,
                  //       ),
                  //       Container()
                  //     ],
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: 8,
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 8),
                  //   child: Row(
                  //     children: [
                  //       Text("choose_item_font_color".tr,
                  //           style: Theme.of(context).textTheme.titleMedium),
                  //       SizedBox(
                  //         width: 20,
                  //       ),
                  //       DefaultButton(
                  //         onTap: () {
                  //           showDialog(
                  //             context: context,
                  //             builder: (BuildContext context) {
                  //               return AlertDialog(
                  //                 title: Text('pick_color'.tr),
                  //                 content: SingleChildScrollView(
                  //                   // child: ColorPicker(
                  //                   //   pickerColor: Colors.red,
                  //                   //   onColorChanged: (Color color) {},
                  //                   // ),
                  //                   // Use Material color picker:
                  //                   //
                  //                   // child: MaterialPicker(
                  //                   //   pickerColor: pickerColor,
                  //                   //   onColorChanged: changeColor,
                  //                   //   showLabel: true, // only on portrait mode
                  //                   // ),
                  //                   //
                  //                   // Use Block color picker:
                  //                   //
                  //                   child: BlockPicker(
                  //                     pickerColor: AppColor.primaryColor,
                  //                     onColorChanged: (Color color) {
                  //                       controller.setitemFontColor(color);
                  //                       print(controller.itemFontColor
                  //                           .toString());
                  //                     },
                  //                   ),
                  //                   //
                  //                   // child: MultipleChoiceBlockPicker(
                  //                   //   pickerColors: currentColors,
                  //                   //   onColorsChanged: changeColors,
                  //                   // ),
                  //                 ),
                  //                 actions: <Widget>[
                  //                   ElevatedButton(
                  //                     child: Text('ok'.tr),
                  //                     onPressed: () {
                  //                       Navigator.of(context).pop();
                  //                     },
                  //                   ),
                  //                 ],
                  //               );
                  //             },
                  //           );
                  //         },
                  //         text: "",
                  //         width: 40,
                  //         color: controller.itemFontColor!,
                  //       ),
                  //       Container()
                  //     ],
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: 8,
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 8),
                  //   child: Row(
                  //     children: [
                  //       Text("choose_background_price".tr,
                  //           style: Theme.of(context).textTheme.titleMedium),
                  //       SizedBox(
                  //         width: 20,
                  //       ),
                  //       DefaultButton(
                  //         onTap: () {
                  //           showDialog(
                  //             context: context,
                  //             builder: (BuildContext context) {
                  //               return AlertDialog(
                  //                 title: Text('pick_color'.tr),
                  //                 content: SingleChildScrollView(
                  //                   // child: ColorPicker(
                  //                   //   pickerColor: Colors.red,
                  //                   //   onColorChanged: (Color color) {},
                  //                   // ),
                  //                   // Use Material color picker:
                  //                   //
                  //                   // child: MaterialPicker(
                  //                   //   pickerColor: pickerColor,
                  //                   //   onColorChanged: changeColor,
                  //                   //   showLabel: true, // only on portrait mode
                  //                   // ),
                  //                   //
                  //                   // Use Block color picker:
                  //                   //
                  //                   child: BlockPicker(
                  //                     pickerColor: AppColor.primaryColor,
                  //                     onColorChanged: (Color color) {
                  //                       controller
                  //                           .setpriceBckgroundColor(color);
                  //                     },
                  //                   ),
                  //                   //
                  //                   // child: MultipleChoiceBlockPicker(
                  //                   //   pickerColors: currentColors,
                  //                   //   onColorsChanged: changeColors,
                  //                   // ),
                  //                 ),
                  //                 actions: <Widget>[
                  //                   ElevatedButton(
                  //                     child: Text('ok'.tr),
                  //                     onPressed: () {
                  //                       Navigator.of(context).pop();
                  //                     },
                  //                   ),
                  //                 ],
                  //               );
                  //             },
                  //           );
                  //         },
                  //         text: "",
                  //         width: 40,
                  //         color: controller.priceBckgroundColor!,
                  //       ),
                  //       Container()
                  //     ],
                  //   ),
                  // ),
                  // // Text(
                  // //   "Number of digits after decimal point",
                  // //   textAlign: TextAlign.start,
                  // //   style:
                  // //       TextStyle(fontSize: 15, color: AppColor.primaryColor),
                  // // ),

                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 24),
                  //   child: Container(
                  //     child: MyTextField(
                  //         format: [
                  //           FilteringTextInputFormatter.allow(
                  //               RegExp(r'^\d+\.?\d{0,1}')),
                  //         ],
                  //         title: "Decimal Places",
                  //         controller: controller.digitsController,
                  //         type: TextInputType.numberWithOptions(
                  //             decimal: false)),
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  // DefaultButton(
                  //     onTap: () {
                  //       if (controller.digitsController.text.isNotEmpty) {
                  //         controller.saveNumberOfDigits();
                  //         alertInfoDialog(
                  //             "Save Success", "Info", Colors.green);
                  //       } else
                  //         alertInfoDialog("Save Failed , Text Field is Empty",
                  //             "Info", Colors.red);
                  //     },
                  //     text: "save".tr),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
