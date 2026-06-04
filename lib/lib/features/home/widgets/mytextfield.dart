import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';

class MyTextField extends StatelessWidget {
  MyTextField({
    super.key,
    required this.title,
    this.readOnly = false,
    this.hint = '',
    this.suffix,
    this.errorMessage,
    required this.controller,
    this.format,
    this.type,
  });

  String title;
  String? errorMessage;
  String hint;
  Widget? suffix;
  TextEditingController controller = TextEditingController();
  TextInputType? type;
  bool? readOnly;
  List<TextInputFormatter>? format;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: AppColor.primaryColor, fontSize: 13),

          //  size: 11,
        ),
        TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return errorMessage;
            }
            return null;
          },
          readOnly: readOnly!,
          controller: controller,
          keyboardType: type,
          inputFormatters: format,
          style:
              MediaQuery.of(context).orientation == Orientation.portrait
                  ? Theme.of(context).textTheme.labelLarge
                  : Theme.of(context).textTheme.labelMedium,
          decoration: InputDecoration(
            contentPadding:
                MediaQuery.of(context).orientation == Orientation.portrait
                    ? const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8)
                    : const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8),
            hintText: hint,
            suffixIcon: suffix,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          ),
        ),
      ],
    );
  }
}
