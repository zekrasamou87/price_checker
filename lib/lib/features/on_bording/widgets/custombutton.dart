import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/features/on_bording/controller/onbording_controller.dart';

class CustomButtonOnBoarding extends GetView<OnBoardingControllerImp> {
  CustomButtonOnBoarding({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color,
  }) : super(key: key);
  void Function() onPressed;
  String text;
  Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      height: 40,
      child: MaterialButton(
        padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 0),
        textColor: Colors.white,
        // onPressed: () {
        //   controller.next();
        // },
        onPressed: onPressed,
        color: color,
        // child: Text("continue".tr),
        child: Text(text),
      ),
    );
  }
}
