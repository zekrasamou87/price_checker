import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/controller/homescreen_controller.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/features/settings/controller/settings_controller.dart';

import '../core/class/statusrequest.dart';
import '../core/functions/check_internet.dart';
import '../core/services/services.dart';
import '../data/datasource/api/api_call.dart';
import '../data/datasource/sqflite/sqflite_call.dart';
import '../data/model/itemmodel.dart';

class CheckerSettingsController extends GetxController {
  bool onLine = true;
  String currentOption = "Camera";
  MyServices myServices = Get.find();

  late TextEditingController digitsController;
  SettingsController settingsController = Get.put(SettingsController());
  // HomeScreenControllerImp homeScreenControllerImp = Get.put(
  //   HomeScreenControllerImp(),
  // );

  Color? itemFontColor = AppColor.primaryColor;
  Color? priceFontColor = Colors.white;
  Color? priceBckgroundColor = AppColor.primaryColor;

  setitemFontColor(Color color) {
    itemFontColor = color;

    myServices.sharedPreferences.setInt("itemFontColor", color.value);

    // print(Color(color.value));

    update();
  }

  setpriceFontColor(Color color) {
    priceFontColor = color;
    myServices.sharedPreferences.setInt("priceFontColor", color.value);
    update();
  }

  setpriceBckgroundColor(Color color) {
    priceBckgroundColor = color;
    myServices.sharedPreferences.setInt("priceBckgroundColor", color.value);
    update();
  }

  connectionOnline(bool type) {
    // homeScreenControllerImp.itemsList = [];
    // homeScreenControllerImp.clearItemData();
    this.onLine = type;
    update();
    myServices.sharedPreferences.setBool("connectionType", type);
  }

  saveCheckerType() {
    myServices.sharedPreferences.setString("scanType", currentOption);
  }

  saveNumberOfDigits() {
    myServices.sharedPreferences.setInt(
      "numberOfDigits",
      int.parse(digitsController.text.trim()),
    );
  }

  StatusRequest statusRequest = StatusRequest.none;

  updateStatusRequest(StatusRequest status) {
    this.statusRequest = status;
    update();
  }

  void getEditedItemsFromApi() {}

  void setCamera(String currentOptions) {
    this.currentOption = currentOptions;
    update();
    myServices.sharedPreferences.setString("scanType", currentOptions);
  }

  @override
  void dispose() {
    digitsController.dispose();
    super.dispose();
  }

  @override
  void onInit() {
    digitsController = TextEditingController();
    if (myServices.sharedPreferences.getInt("numberOfDigits") == null) {
      digitsController.text = "0";
    } else
      digitsController.text =
          myServices.sharedPreferences.getInt("numberOfDigits").toString();

    bool? connectionType = myServices.sharedPreferences.getBool(
      "connectionType",
    );
    if (connectionType != null)
      this.onLine = myServices.sharedPreferences.getBool("connectionType")!;
    else
      this.onLine = true;

    String? scanOption = myServices.sharedPreferences.getString("scanType");
    if (scanOption != null)
      this.currentOption = myServices.sharedPreferences.getString("scanType")!;
    else
      scanOption = "Camera";
    // //Item Font Color
    //     if (myServices.sharedPreferences.getInt("itemFontColor") != null) {
    //       setitemFontColor(
    //           Color(myServices.sharedPreferences.getInt("itemFontColor")!));
    //     } else {
    //       setitemFontColor(AppColor.primaryColor);
    //     }

    // //Price Font Color
    //     if (myServices.sharedPreferences.getInt("priceFontColor") != null) {
    //       setpriceFontColor(
    //           Color(myServices.sharedPreferences.getInt("priceFontColor")!));
    //       ;
    //     } else {
    //       setpriceFontColor(Colors.white);
    //     }

    //     //price Background Color
    //     if (myServices.sharedPreferences.getInt("priceBckgroundColor") != null) {
    //       setpriceBckgroundColor(
    //           Color(myServices.sharedPreferences.getInt("priceBckgroundColor")!));
    //     } else {
    //       setpriceBckgroundColor(AppColor.primaryColor);
    //     }

    SqfliteCall.createBatabaseAndTable();
    super.onInit();
  }
}
