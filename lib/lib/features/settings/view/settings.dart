import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:price_ckecker_app/lib/controller/homescreen_controller.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/features/ScanQR/view/scan_qr_screen.dart';
import 'package:price_ckecker_app/lib/features/home/home_screen.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/default_button.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/mytextfield.dart';
import 'package:price_ckecker_app/lib/features/settings/controller/settings_controller.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});
  SettingsController controller = Get.put(SettingsController());
  HomeScreenControllerImp homeController = Get.put(HomeScreenControllerImp());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("connection_settings".tr),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        centerTitle: true,
        shadowColor: const Color.fromARGB(255, 88, 85, 224),
        elevation: 6,
        backgroundColor: AppColor.primaryColor,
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

      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: 0,
      //   onTap: (index) {
      //     // setState(() {
      //     //   _currentIndex = index;
      //     // });
      //   },
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: Icon(
      //         Icons.home,
      //         color: AppColor.primaryColor,
      //       ),
      //       label: 'Home',
      //     ),
      //     // BottomNavigationBarItem(
      //     //   icon: Icon(Icons.person),
      //     //   label: '',
      //     // ),
      //     BottomNavigationBarItem(
      //       icon: Icon(
      //         Icons.settings,
      //         color: AppColor.primaryColor,
      //       ),
      //       label: 'Settings',
      //     ),
      //   ],
      // ),
      body: GetBuilder<SettingsController>(
        init: SettingsController(),
        builder: (value) {
          return Padding(
            padding: const EdgeInsets.only(top: 8, left: 20, right: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MediaQuery.of(context).orientation == Orientation.landscape
                      ? LandscapeDesign()
                      : PortraitDesign(),
                  //  PortraitDesign(),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // QrButton(
                      //   onTap: () {
                      //     Navigator.push(
                      //         context,
                      //         MaterialPageRoute(
                      //             builder: (builder) => MyMobileScanner()));
                      //   },
                      // ),
                      DefaultButton(
                        onTap: () {
                          controller.checkConnection(
                            controller.serverName.text.trim(),
                            controller.port.text.trim(),
                            controller.databaseName.text.trim(),
                          );
                        },
                        text: 'check'.tr,
                        width: MediaQuery.of(context).size.width * 0.3,
                      ),
                      DefaultButton(
                        enabled:
                            (controller.statusRequest == StatusRequest.success)
                                ? true
                                : false,
                        color:
                            (controller.statusRequest == StatusRequest.success)
                                ? AppColor.primaryColor
                                : AppColor.grey,
                        onTap: () {
                          if (controller.serverName.text.trim() != "" &&
                              controller.port.text.trim() != "" &&
                              controller.databaseName.text.trim() != "" &&
                              controller.priceType.text.trim() != "") {
                            controller.saveSettingInformation();

                            homeController.serverName =
                                controller.serverName.text.trim();
                            homeController.port = controller.port.text.trim();
                            homeController.databaseName =
                                controller.databaseName.text.trim();
                            homeController.priceType =
                                controller.priceType.text.trim();

                            // controller.checkConnection(
                            //   controller.serverName.text.trim(),
                            //   controller.port.text.trim(),
                            //   controller.databaseName.text.trim(),
                            // );
                            // if (controller.statusRequest ==
                            //     StatusRequest.success) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (builder) => HomeScreen(),
                              ),
                            );
                            //    }

                            // controller.checkConnection(
                            //   controller.serverName.text.trim(),
                            //   controller.port.text.trim(),
                            //   controller.databaseName.text.trim(),
                            // );
                          } else {
                            // Get.defaultDialog(
                            //     title: "ُerror",
                            //   );

                            Get.defaultDialog(
                              textConfirm: "ok".tr,
                              confirmTextColor: Colors.white,
                              buttonColor: Colors.red,
                              onConfirm: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (builder) => SettingsPage(),
                                  ),
                                );
                              },
                              barrierDismissible: false,
                              radius: 50,
                              title: "error".tr,
                              titleStyle: TextStyle(color: Colors.red),
                              middleText:
                                  "Server name or port or database or pricetype no correct",
                              // content: Container(
                              //   height: 200,
                              //   child: Expanded(
                              //     child: Column(
                              //       children: [
                              //         Icon(Icons.error),
                              //        // Text("$message"),
                              //         Text("empty_message".tr),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                            );
                          }
                        },
                        text: 'save'.tr,
                        width: MediaQuery.of(context).size.width * 0.3,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Or",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (builder) => ScanQRScreen()),
                      );
                    },
                    child: Text(
                      "use_qr_code".tr,
                      style: TextStyle(
                        color: AppColor.secondaryColor,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),

                  (controller.statusRequest == StatusRequest.success)
                      ? Text(
                        "connection_success".tr,
                        style: TextStyle(color: Colors.green),
                      )
                      : Text("noconnection".tr),
                  // (controller.statusRequest == StatusRequest.success)
                  //     ? Center(
                  //         child: Container(
                  //           height: 100,
                  //           child: Lottie.asset(
                  //             'assets/images/success.json',
                  //           ),
                  //         ),
                  //       )
                  //     : Container(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget PortraitDesign() {
    return Form(
      //  key: controller.formstate,
      child: ListView(
        shrinkWrap: true,
        primary: false,
        children: [
          MyTextField(
            controller: controller.serverName,
            title: 'server_name'.tr,
            errorMessage: 'enter_server_name',
            // hint: 'Type Server Name Here',
          ),
          SizedBox(height: 4),
          MyTextField(
            controller: controller.port,
            title: 'port'.tr,
            errorMessage: 'enter_port',
            //  hint: 'Type Port Here',
          ),
          SizedBox(height: 4),
          MyTextField(
            controller: controller.databaseName,
            title: 'database'.tr,
            errorMessage: 'enter_database_name'.tr,
            // hint: 'Type Database Name Here',
          ),
          SizedBox(height: 4),
          MyTextField(
            //  readOnly: true,
            controller: controller.priceType,
            title: 'pricetype'.tr,
            errorMessage: 'enter_price_type'.tr,

            // hint: 'Type Price Type Here',
            suffix: Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: DropdownButton(
                isDense: true,

                //  isExpanded: true,
                padding: EdgeInsets.only(right: 10),
                borderRadius: BorderRadius.circular(12),
                items:
                    controller.priceTypes.map((e) {
                      return DropdownMenuItem(
                        child: Text(
                          e.tr,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        value: e.tr,
                      );
                    }).toList(),
                icon: Icon(Icons.keyboard_arrow_down),
                underline: SizedBox(),
                onChanged: (newStatus) {
                  // setState(() {
                  print(newStatus);

                  controller.priceType.text = newStatus!;

                  // });
                },
              ),
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget LandscapeDesign() {
    return Form(
      //  key: controller.formstate,
      child: ListView(
        shrinkWrap: true,
        primary: false,
        children: [
          Row(
            children: [
              Expanded(
                child: MyTextField(
                  controller: controller.serverName,
                  title: 'server_name'.tr,
                  errorMessage: 'enter_server_name',
                  // hint: 'Type Server Name Here',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: MyTextField(
                  controller: controller.port,
                  title: 'port'.tr,
                  errorMessage: 'enter_port',
                  //  hint: 'Type Port Here',
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: MyTextField(
                  controller: controller.databaseName,
                  title: 'database'.tr,
                  errorMessage: 'enter_database_name',
                  // hint: 'Type Database Name Here',
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: MyTextField(
                  //  readOnly: true,
                  controller: controller.priceType,
                  title: 'pricetype'.tr,
                  errorMessage: 'enter_price_type',

                  // hint: 'Type Price Type Here',
                  suffix: DropdownButton(
                    isDense: true,

                    //  isExpanded: true,
                    padding: EdgeInsets.only(right: 10),
                    borderRadius: BorderRadius.circular(12),
                    items:
                        controller.priceTypes.map((e) {
                          return DropdownMenuItem(
                            child: Text(
                              e.tr,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            value: e.tr,
                          );
                        }).toList(),
                    icon: Icon(Icons.keyboard_arrow_down),
                    underline: SizedBox(),
                    onChanged: (newStatus) {
                      print(newStatus);

                      controller.priceType.text = newStatus!;
                    },
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
