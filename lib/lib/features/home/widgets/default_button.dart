import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/small_text.dart';

class DefaultButton extends StatelessWidget {
  DefaultButton({
    super.key,
    required this.onTap,
    this.height = 40,
    this.width = 100,
    this.color = AppColor.primaryColor,
    this.enabled,
    required this.text,
  });
  void Function() onTap;
  double height;
  double width;
  Color color;
  String text;
  bool? enabled;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // onTap: () {
      //   //  controller.loadItemsByBarcode();
      // },
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color,
        ),
        child: SmallText(
          text,
          color: Colors.white,
          size: 16,
          weight: FontWeight.bold,
        ),
      ),
    );
  }
}
