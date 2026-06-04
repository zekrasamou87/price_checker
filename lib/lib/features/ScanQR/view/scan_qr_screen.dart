import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/core/functions/my_alert.dart';
import 'package:price_ckecker_app/lib/features/settings/controller/settings_controller.dart';
import 'package:price_ckecker_app/lib/features/settings/view/my_mobile_scanner.dart';
import 'package:price_ckecker_app/lib/features/settings/view/settings.dart';

class ScanQRScreen extends StatelessWidget {
  ScanQRScreen({super.key});
  SettingsController settingsController = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("price_checker".tr),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        centerTitle: true,
        shadowColor: const Color.fromARGB(255, 88, 85, 224),
        elevation: 6,
        backgroundColor: AppColor.primaryColor,
        automaticallyImplyLeading: false,
        // leading: Builder(
        //   builder: (context) {
        //     return IconButton(
        //       icon: const Icon(
        //         Icons.arrow_back,
        //         color: Colors.white,
        //       ),
        //       onPressed: () {
        //         Navigator.push(context,
        //             MaterialPageRoute(builder: (builder) => HomeScreen()));
        //         controller.setSaveSettings(false);
        //       },
        //     );
        //   },
        // ),
      ),
      body: WillPopScope(
        onWillPop: alertExitApp,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: MediaQuery.of(context).size.width * 0.2),
            Text(
              "scan_qr".tr,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.primaryColor),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (builder) => MyMobileScanner(),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.qr_code_outlined,
                    color: AppColor.primaryColor,
                    size: MediaQuery.of(context).size.width * 0.3,
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),

            (settingsController.statusRequest == StatusRequest.loading)
                ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      //  color: Colors.red, //Colors.white.withOpacity(0.5),
                      child: const Center(child: LinearProgressIndicator()),
                    ),
                  ),
                )
                : Container(),

            SizedBox(height: 30),
            Text(
              "or".tr,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (builder) => SettingsPage()),
                );
              },
              child: Text(
                "add_settings_manually".tr,
                style: TextStyle(
                  color: AppColor.secondaryColor,
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            SizedBox(height: 20),

            (settingsController.statusRequest != StatusRequest.success)
                ? Text("noconnection".tr)
                : Container(),
            // Align(
            //   alignment: Alignment.bottomCenter,
            //   child: Padding(
            //     padding: const EdgeInsets.symmetric(horizontal: 50),
            //     child: DefaultButton(
            //         onTap: () {
            //           settingsController.checkConnection(
            //               settingsController.serverName.text.trim(),
            //               settingsController.port.text.trim(),
            //               settingsController.databaseName.text.trim());
            //         },
            //         text: "Connect",
            //         width: MediaQuery.of(context).size.width),
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
