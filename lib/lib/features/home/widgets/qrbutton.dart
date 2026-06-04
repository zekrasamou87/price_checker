import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';

class QrButton extends StatelessWidget {
  QrButton({
    super.key,
    required this.onTap,
    this.height = 40,
    this.width = 100,
    this.color = AppColor.primaryColor,
  });
  void Function() onTap;
  double height;
  double width;
  Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color,
        ),
        child: Icon(Icons.qr_code, color: Colors.white),
      ),
    );
  }
}
