import 'package:flutter/material.dart';

import '../../../data/datasource/static/static.dart';
import '../../../data/model/licensemodel.dart';

class LicenseListWidgetEn extends StatelessWidget {
  LicenseListWidgetEn(
    List<LicenseModel> licenseListEn, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: LicenseListEn.length,
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      primary: false,
      itemBuilder: (BuildContext context, int index) {
        return Text(
          textAlign: TextAlign.justify,
          LicenseListEn[index].text!,
          style: LicenseListEn[index].isTitle!
              ? const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                )
              : const TextStyle(),
        );
      },
    );
  }
}
