import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/data/datasource/static/static.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/big_text.dart';
import '../../core/constant/color.dart';
import '../../core/constant/imageassets.dart';
import '../../core/services/services.dart';
import 'widgets/licenselistwidgetAr.dart';
import 'widgets/licenselistwidgetEn.dart';
import '../home/home_screen.dart';

class LicenseScreen extends StatelessWidget {
  LicenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    MyServices myServices = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: Text("license".tr),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        centerTitle: true,
        shadowColor: const Color.fromARGB(255, 88, 85, 224),
        elevation: 6,
        backgroundColor: AppColor.primaryColor,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                // Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => HomeScreen()),
                );
              },
            );
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BigText(
                "Price Checker",
                color: const Color.fromARGB(255, 37, 37, 37),
              ),
              Container(
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage(AppImageAsset.small_logo),
                ),
              ),
              BigText("1.0.0"),
              BigText("Update Copmany Copyright © 2024", size: 14),
              SizedBox(height: 20),
              //  LicenseListWidgetEn(LicenseListEn),
              myServices.sharedPreferences.getString("lang") == "en"
                  ? LicenseListWidgetEn(LicenseListEn)
                  : LicenseListWidgetAr(LicenseListAr),
            ],
          ),
        ),
      ),
    );
  }
}
