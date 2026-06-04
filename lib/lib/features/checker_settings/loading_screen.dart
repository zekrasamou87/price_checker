import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/controller/checker_settings_controller.dart';
import 'package:price_ckecker_app/lib/core/class/statusdata.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/features/checker_settings/checker_settings.dart';
import 'package:price_ckecker_app/lib/features/checker_settings/controller/loading_controller.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/default_button.dart';

class LoadingItemsScreen extends StatelessWidget {
  LoadingItemsScreen({super.key});

  // CheckerSettingsController controller = Get.find();
  LoadingController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //   appBar: AppBar(),
      body: GetBuilder<LoadingController>(
        init: LoadingController(),
        builder:
            (controller) => Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            //  color: Colors.red, //Colors.white.withOpacity(0.5),
                            child: const Center(
                              child: LinearProgressIndicator(),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(controller.index.toString()),
                          Text(" / "),
                          Text(controller.length.toString()),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [Text("items_loading".tr)],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          DefaultButton(
                            onTap: () {
                              controller.setStopIndex(controller.index);
                              controller.setstop(true);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (builder) => SettingsCheckerPage(),
                                ),
                              );
                            },
                            text: "cancel".tr,
                            // (controller.index == controller.length &&
                            //         controller.index != 0)
                            //     ? "ok".tr
                            //     : "cancel".tr,
                          ),
                          DefaultButton(
                            enabled:
                                controller.statusRequest ==
                                        StatusRequest.success
                                    ? true
                                    : false,
                            onTap: () {
                              // if (controller.stopIndex! > 0) {
                              //   controller.setStopIndex(controller.index);
                              // } else {
                              //   controller.setStopIndex(controller.length);
                              // }
                              // print("index-----------------------");
                              // print(controller.index);
                              // print(controller.stopIndex);
                              controller.saveItemsToDatabase(
                                controller.items,
                                controller.stopIndex!,
                              );

                              // controller.stopIndex == 0
                              //     ? controller.saveItemsToDatabase(
                              //       controller.items,
                              //       false,
                              //     )
                              //     : controller.saveItemsToDatabase(
                              //       controller.items,
                              //       true,
                              //     );
                              // if (controller.stop)
                              //   Get.off(() => SettingsCheckerPage());
                            },
                            text: "load".tr,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
