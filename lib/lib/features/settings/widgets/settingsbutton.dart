import 'package:flutter/material.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/small_text.dart';

// ignore: must_be_immutable
class SettingsButton extends StatelessWidget {
  SettingsButton({
    super.key,
    this.onTap,
    this.color = AppColor.primaryColor,
    this.textColor = Colors.white,
    required this.text,
  });
  void Function()? onTap;

  Color color;
  String text;
  Color textColor;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      child: SmallText(
        text,
        color: textColor,
        size: 16,
        weight: FontWeight.bold,
      ),
    );
  }
}
