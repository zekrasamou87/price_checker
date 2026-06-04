import 'package:flutter/material.dart';

import '../../../data/datasource/static/static.dart';
import '../../../data/model/licensemodel.dart';

class LicenseListWidgetAr extends StatelessWidget {
  LicenseListWidgetAr(
    List<LicenseModel> licenseListAr, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: LicenseListAr.length,
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      primary: false,
      itemBuilder: (BuildContext context, int index) {
        return Text(
          textAlign: TextAlign.justify,
          LicenseListAr[index].text!,
          style: LicenseListAr[index].isTitle!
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
