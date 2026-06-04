import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';

Future<bool> alertExitApp() {
  Get.defaultDialog(
    title: "alert".tr,
    titleStyle: const TextStyle(
      color: AppColor.primaryColor,
      fontWeight: FontWeight.bold,
    ),
    middleText: "exit_msg".tr,
    actions: [
      ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(AppColor.primaryColor),
        ),
        onPressed: () {
          exit(0);
        },
        child: Text("ok".tr, style: TextStyle(color: Colors.white)),
      ),
      ElevatedButton(
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all(AppColor.primaryColor),
        ),
        onPressed: () {
          Get.back();
        },
        child: Text("cancel".tr, style: TextStyle(color: Colors.white)),
      ),
    ],
  );
  return Future.value(true);
}
