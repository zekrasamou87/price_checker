import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:price_ckecker_app/lib/core/class/statusdata.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/functions/my_alert.dart';
import 'package:price_ckecker_app/lib/data/model/itemmodel.dart';
import 'package:price_ckecker_app/lib/features/ScanQR/view/scan_qr_screen.dart';
import 'package:price_ckecker_app/lib/features/home/widgets/default_button.dart';

import '../../controller/checker_settings_controller.dart';
import '../../controller/homescreen_controller.dart';
import '../../core/constant/color.dart';
import '../drawer/drawer/drawer.dart';

import 'package:dropdown_button2/dropdown_button2.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  HomeScreenControllerImp homeController = Get.put(HomeScreenControllerImp());

  // SettingsControllerImp settingsController = Get.put(SettingsControllerImp());
  CheckerSettingsController checkerSettingsController = Get.put(
    CheckerSettingsController(),
  );

  final AudioPlayer _audioPlayer = AudioPlayer();
  var focusNode = FocusNode();

  Future _playBeep() async {
    await _audioPlayer.play(AssetSource('sounds/Tick.mp3'));
  }

  String? selectedValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: MainDrawer(),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (builder) => ScanQRScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app, color: Colors.white),
            onPressed: () {
              alertExitApp();
            },
          ),
        ],
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: Text("price_checker".tr),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
        centerTitle: true,
        shadowColor: const Color.fromARGB(255, 88, 85, 224),
        elevation: 6,
        backgroundColor: AppColor.primaryColor,
      ),
      body: WillPopScope(
        //  onWillPop: alertExitApp,
        onWillPop: () {
          homeController.refreshItemValues();
          return Future.value(false);
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GetBuilder<HomeScreenControllerImp>(
            init: HomeScreenControllerImp(),
            builder: (HomeScreenControllerImp homeController) {
              return Column(
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        // color: Colors.white,
                        image: DecorationImage(
                          fit: BoxFit.contain,
                          image: AssetImage("assets/images/barcode.jpg"),
                        ),
                      ),
                      padding: EdgeInsets.all(10),
                    ),
                  ),
                  checkerSettingsController.currentOption ==
                          "Barcode" //barcode-----------------------
                      ? Expanded(
                        flex: 0,
                        child: TextFormField(
                          style: const TextStyle(color: AppColor.primaryColor),
                          cursorColor: AppColor.primaryColor,
                          autofocus: homeController.focus!,
                          keyboardType: TextInputType.none,
                          controller: homeController.textEditingController,
                          focusNode: focusNode,
                          onFieldSubmitted: (value) {
                            homeController.updateDataStatus(StatusData.none);
                            // textEditingController.text = value;
                            if (value.isNotEmpty) {
                              if (checkerSettingsController.onLine) {
                                print(value);
                                Future.delayed(Duration(seconds: 2));
                                homeController.getItemOnlineByBarcode(value);
                                Future.delayed(Duration(seconds: 2));
                                value = "";
                                homeController.textEditingController.text = "";
                                homeController.itemName = "";
                                homeController.price = "";
                                homeController.unit = "";
                                FocusScope.of(context).requestFocus(focusNode);
                                //  homeController.focusField(true);
                                if (homeController.statusRequest ==
                                    StatusRequest.offlinefailure) {
                                  homeController.updateStatusRequest(
                                    StatusRequest.none,
                                  );
                                  Get.defaultDialog(
                                    textConfirm: "ok".tr,
                                    onConfirm: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (builder) => HomeScreen(),
                                        ),
                                      );
                                    },
                                    confirmTextColor: Colors.white,
                                    buttonColor: Colors.red,
                                    barrierDismissible: false,
                                    radius: 50,
                                    title: "error".tr,
                                    titleStyle: TextStyle(color: Colors.red),
                                    content: Column(
                                      children: [
                                        Icon(
                                          Icons
                                              .connect_without_contact_outlined,
                                        ),
                                        Text("no_iternet".tr),
                                      ],
                                    ),
                                  );
                                }
                                if (homeController.statusRequest ==
                                    StatusRequest.serverfailure) {
                                  homeController.updateStatusRequest(
                                    StatusRequest.none,
                                  );
                                  Get.defaultDialog(
                                    textConfirm: "ok".tr,
                                    onConfirm: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (builder) => HomeScreen(),
                                        ),
                                      );
                                    },
                                    confirmTextColor: Colors.white,
                                    buttonColor: Colors.red,
                                    barrierDismissible: false,
                                    radius: 50,
                                    title: "error".tr,
                                    titleStyle: TextStyle(color: Colors.red),
                                    content: Column(
                                      children: [
                                        Icon(
                                          Icons
                                              .connect_without_contact_outlined,
                                        ),
                                        Text("noconnection".tr),
                                      ],
                                    ),
                                  );
                                  if (homeController.itemName != null)
                                    if (homeController.itemName!.isNotEmpty) {
                                      _playBeep();
                                    }
                                }
                              } else //OffLine
                              {
                                homeController.getItemOfflineByBarcode(value);
                                if (homeController.itemName != null)
                                  if (homeController.itemName!.isNotEmpty) {
                                    _playBeep();
                                  }
                                homeController.textEditingController.text = "";
                                FocusScope.of(context).requestFocus(focusNode);
                              }
                            }
                          },
                          decoration: InputDecoration(
                            hintText: "barcode".tr,
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25.0),
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(0),
                            ),
                          ),
                        ),
                      )
                      : checkerSettingsController.currentOption == "Camera"
                      ? Expanded(
                        flex: 1,
                        child: Container(
                          child: Container(
                            child: MobileScanner(
                              onDetect: (barcodes, args) async {
                                if (homeController.gotBarcodeValue) {
                                  homeController.item = [];
                                  return;
                                } else {
                                  homeController.gotBarcode(true);
                                  homeController.updateDataStatus(
                                    StatusData.none,
                                  );

                                  // if (!isScannedComleted) {

                                  String? code = barcodes.rawValue;

                                  //   isScannedComleted = true;
                                  if (code != null) {
                                    //    homeController.scannerStop();
                                    if (checkerSettingsController.onLine) {
                                      print(code);
                                      homeController.getItemOnlineByBarcode(
                                        code,
                                      );

                                      if (homeController.itemName != null) {
                                        if (homeController
                                                .itemName!
                                                .isNotEmpty &&
                                            homeController.itemName != "") {
                                          _playBeep();
                                        }
                                      }
                                      print(homeController.itemName);
                                      if (homeController.statusRequest ==
                                          StatusRequest.offlinefailure) {
                                        homeController.updateStatusRequest(
                                          StatusRequest.none,
                                        );
                                        Get.defaultDialog(
                                          textConfirm: "ok".tr,
                                          onConfirm: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder:
                                                    (builder) => HomeScreen(),
                                              ),
                                            );
                                          },
                                          confirmTextColor: Colors.white,
                                          buttonColor: Colors.red,
                                          barrierDismissible: false,
                                          radius: 50,
                                          title: "error".tr,
                                          titleStyle: TextStyle(
                                            color: Colors.red,
                                          ),
                                          content: Column(
                                            children: [
                                              Icon(
                                                Icons
                                                    .connect_without_contact_outlined,
                                              ),
                                              Text("no_iternet".tr),
                                            ],
                                          ),
                                        );
                                      }
                                      if (homeController.statusRequest ==
                                          StatusRequest.serverfailure) {
                                        homeController.updateStatusRequest(
                                          StatusRequest.none,
                                        );

                                        Get.defaultDialog(
                                          textConfirm: "ok".tr,
                                          onConfirm: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder:
                                                    (builder) => HomeScreen(),
                                              ),
                                            );
                                          },
                                          confirmTextColor: Colors.white,
                                          buttonColor: Colors.red,
                                          barrierDismissible: false,
                                          radius: 50,
                                          title: "error".tr,
                                          titleStyle: TextStyle(
                                            color: Colors.red,
                                          ),
                                          content: Column(
                                            children: [
                                              Icon(
                                                Icons
                                                    .connect_without_contact_outlined,
                                              ),
                                              Text("noconnection".tr),
                                            ],
                                          ),
                                        );
                                      }

                                      // if (homeController.statusRequest ==
                                      //     StatusRequest.failure) {
                                      //   homeController.updateStatusRequest(
                                      //       StatusRequest.none);

                                      //   Get.defaultDialog(
                                      //       textConfirm: "ok".tr,
                                      //       onConfirm: () {
                                      //         Navigator.push(
                                      //             context,
                                      //             MaterialPageRoute(
                                      //                 builder: (builder) =>
                                      //                     HomeScreen()));
                                      //       },
                                      //       confirmTextColor: Colors.white,
                                      //       buttonColor: Colors.red,
                                      //       barrierDismissible: false,
                                      //       radius: 50,
                                      //       title: "error".tr,
                                      //       titleStyle:
                                      //           TextStyle(color: Colors.red),
                                      //       content: Column(
                                      //         children: [
                                      //           Icon(Icons
                                      //               .connect_without_contact_outlined),
                                      //           Text("noconnection".tr),
                                      //         ],
                                      //       ));
                                      // }
                                    } else //OffLine
                                    {
                                      homeController.getItemOfflineByBarcode(
                                        code,
                                      );

                                      if (homeController.itemName != null) {
                                        if (homeController
                                                .itemName!
                                                .isNotEmpty &&
                                            homeController.itemName != "") {
                                          _playBeep();
                                        }
                                      }
                                    }

                                    print(code);
                                    homeController.gotBarcode(false);
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                      )
                      : Container(
                        width: MediaQuery.sizeOf(context).width * 0.8,

                        child:
                            homeController.itemsList != null
                                ? DropdownButtonHideUnderline(
                                  child: DropdownButton2<String>(
                                    dropdownSearchData: DropdownSearchData(
                                      searchController:
                                          homeController
                                              .textEditingControllerName,
                                      searchInnerWidgetHeight: 50,
                                      searchInnerWidget: Container(
                                        height: 60,
                                        padding: const EdgeInsets.only(
                                          top: 8,
                                          bottom: 4,
                                          right: 8,
                                          left: 8,
                                        ),
                                        child: TextFormField(
                                          expands: true,
                                          maxLines: null,
                                          controller:
                                              homeController
                                                  .textEditingControllerName,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 10,
                                                  vertical: 8,
                                                ),
                                            hintText: 'search_for_item'.tr,
                                            hintStyle: const TextStyle(
                                              fontSize: 12,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                          ),
                                        ),
                                      ),
                                      searchMatchFn: (item, searchValue) {
                                        return item.value.toString().contains(
                                          searchValue,
                                        );
                                      },
                                    ),
                                    onMenuStateChange: (isOpen) {
                                      if (!isOpen) {
                                        homeController.textEditingControllerName
                                            .clear();
                                      }
                                    },
                                    buttonStyleData: ButtonStyleData(
                                      height: 40,
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.45,
                                      padding: const EdgeInsets.only(
                                        left: 14,
                                        right: 14,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: AppColor.primaryColor,
                                        ),
                                        color: Colors.white,
                                      ),
                                      elevation: 1,
                                    ),
                                    isExpanded: true,
                                    hint: Row(
                                      children: [
                                        Icon(
                                          Icons.list,
                                          size: 12,
                                          color: AppColor.primaryColor,
                                        ),
                                        SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            "${homeController.itemName}",

                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: AppColor.primaryColor,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),

                                    items:
                                        homeController.itemsList!.map((
                                          ItemModel item,
                                        ) {
                                          return DropdownMenuItem<String>(
                                            value: item.Item,
                                            child: Text(
                                              item.Item!,
                                              style: const TextStyle(
                                                fontSize: 14,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                    value: selectedValue,
                                    onChanged: (String? value) {
                                      homeController.setItemName(value);
                                    },
                                    // buttonStyleData: const ButtonStyleData(
                                    //   padding: EdgeInsets.symmetric(horizontal: 16),
                                    //   height: 40,
                                    //   width: 140,
                                    // ),
                                    menuItemStyleData: const MenuItemStyleData(
                                      height: 40,
                                    ),
                                  ),
                                )
                                : (checkerSettingsController.currentOption ==
                                        "Name" &&
                                    homeController.statusRequest ==
                                        StatusRequest.loading)
                                ? Center(
                                  child: Column(
                                    children: [
                                      LinearProgressIndicator(),
                                      Container(child: Text("Loading".tr)),
                                    ],
                                  ),
                                )
                                : Container(),
                      ),
                  //Name
                  Expanded(
                    flex: 3,
                    child: GetBuilder<HomeScreenControllerImp>(
                      init: HomeScreenControllerImp(),
                      builder: (homeController) {
                        return Container(
                          padding: EdgeInsets.only(top: 20),
                          child: ItemAndPrice(),
                        );
                        // child: (homeController.statusData ==
                        //         StatusData.success)
                        //     ? ItemAndPrice()
                        //     : Container());

                        // (homeController.statusData == StatusData.fail)
                        //     ? noItemWidget()
                        //     : ItemAndPrice());
                        // child: ItemAndPrice());
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget ItemAndPrice() {
    return GetBuilder<HomeScreenControllerImp>(
      init: HomeScreenControllerImp(),
      builder: (homeController) {
        return ListView(
          shrinkWrap: true,
          primary: false,
          children: [
            Container(
              //  padding: EdgeInsets.all(8),
              alignment: Alignment.center,
              width: double.infinity,
              child: Text(
                (homeController.itemName! == "")
                    ? "no_item_found".tr
                    : homeController.itemName!,
                textAlign: TextAlign.center,
                // "Item ",
                style: TextStyle(
                  //  color: checkerSettingsController.itemFontColor,
                  color: AppColor.primaryColor,
                  fontSize: 20,
                ),
              ),
            ),
            Container(
              alignment: Alignment.center,
              child: Text(
                homeController.unit! != ""
                    ? "    (${homeController.unit!})"
                    : homeController.unit!,
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            Container(
              padding: EdgeInsets.all(8),
              // color: AppColor.primaryColor,
              color: checkerSettingsController.priceBckgroundColor,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    homeController.price!,
                    style: TextStyle(
                      // color: checkerSettingsController.priceFontColor,
                      color: Colors.white,
                      fontSize: 34,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  image: DecorationImage(
                    fit: BoxFit.contain,
                    image: AssetImage("assets/images/basket.jpg"),
                  ),
                ),
                padding: EdgeInsets.all(50),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget noItemWidget() {
    return Container(
      padding: EdgeInsets.only(top: 60, left: 60, right: 60),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              image: DecorationImage(
                fit: BoxFit.contain,
                image: AssetImage("assets/images/nodata.png"),
              ),
            ),
            padding: EdgeInsets.all(50),
          ),
          SizedBox(height: 30),
          Text(
            "no_item_found".tr,
            style: TextStyle(color: AppColor.primaryColor, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
