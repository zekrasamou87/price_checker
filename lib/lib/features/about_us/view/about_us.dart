import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';
import '../../../core/constant/color.dart';
import '../../../core/services/services.dart';
import '../widgets/aboutusAr.dart';
import '../widgets/aboutusEn.dart';

class AboutUs extends StatelessWidget {
  AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    MyServices myServices = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: Text("about_us".tr),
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
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  myServices.sharedPreferences.getString("lang") == "en"
                      ? AboutUsListEn()
                      : AboutUsListAr(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
