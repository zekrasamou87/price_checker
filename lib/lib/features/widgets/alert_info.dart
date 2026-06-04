import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> alertInfoDialog(String? message, String title, Color color) {
  Get.defaultDialog(
      title: title,
      titleStyle: const TextStyle(
          color: Color.fromARGB(255, 116, 2, 2), fontWeight: FontWeight.bold),
      middleText: message!,
      actions: [
        ElevatedButton(
            style:
                ButtonStyle(backgroundColor: MaterialStateProperty.all(color)),
            onPressed: () {
              Get.back();
            },
            child: const Text(
              "OK",
              style: TextStyle(color: Colors.white),
            )),
      ]);
  return Future.value(true);
}
