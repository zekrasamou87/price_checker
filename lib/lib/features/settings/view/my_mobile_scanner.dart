import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';
import 'package:price_ckecker_app/lib/features/settings/controller/settings_controller.dart';

class MyMobileScanner extends StatefulWidget {
  const MyMobileScanner({super.key});

  @override
  State<MyMobileScanner> createState() => _MyMobileScannerState();
}

class _MyMobileScannerState extends State<MyMobileScanner> {
  bool isScannedComleted = false;
  void closeScreen() {
    isScannedComleted = false;
  }

  SettingsController settingsController = Get.put(SettingsController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Expanded(flex: 2, child: Container()),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color:
                        AppColor
                            .primaryColor, //                   <--- border color
                    width: 5.0,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: MobileScanner(
                  allowDuplicates: true,
                  onDetect: (barcodes, args) {
                    if (!isScannedComleted) {
                      String code = barcodes.rawValue ?? '---';
                      isScannedComleted = true;
                      print(code);
                      settingsController.getDataFromQR(code);
                      settingsController.saveSettingInformation();
                    }

                    if ((settingsController.statusRequest ==
                            StatusRequest.offlinefailure) ||
                        (settingsController.statusRequest ==
                            StatusRequest.failure) ||
                        (settingsController.statusRequest ==
                            StatusRequest.serverfailure)) {
                      Get.back();
                    }
                    if (settingsController.statusRequest ==
                        StatusRequest.success) {
                      isScannedComleted = true;
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (builder) => HomeScreen()),
                      );
                    }

                    settingsController.checkConnection(
                      settingsController.serverNameValue!.trim(),
                      settingsController.portValue!.trim(),
                      settingsController.databaseNameValue!.trim(),
                    );
                  },
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: GetBuilder<SettingsController>(
              init: SettingsController(),
              builder: (controller) {
                return (settingsController.statusRequest ==
                        StatusRequest.loading)
                    ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          //  color: Colors.red, //Colors.white.withOpacity(0.5),
                          child: const Center(child: LinearProgressIndicator()),
                        ),
                      ),
                    )
                    : Container();
                // child: ItemAndPrice());
              },
            ),
          ),
        ],
      ),
    );
  }
}
