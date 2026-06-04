import 'dart:convert';
import 'dart:ffi';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:price_ckecker_app/lib/controller/checker_settings_controller.dart';
import 'package:price_ckecker_app/lib/core/class/statusdata.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';
import 'package:price_ckecker_app/lib/data/model/itemmodel.dart';
import 'package:price_ckecker_app/lib/features/settings/controller/settings_controller.dart';
import '../core/functions/check_internet.dart';
import '../data/datasource/api/api_call.dart';
import '../data/datasource/sqflite/sqflite_call.dart';

abstract class HomeScreenController extends GetxController {}

class HomeScreenControllerImp extends HomeScreenController {
  String? itemName = "---";
  String? price = "";
  String? unit = "";

  StatusData statusData = StatusData.none;
  List<ItemModel> item = [];

  bool gotBarcodeValue = false;

  String? serverName;
  String? port;
  String? databaseName;
  String? priceType;
  List<ItemModel>? itemsList;

  bool? focus = true;

  MyServices myServices = Get.find();

  late TextEditingController textEditingController;
  late TextEditingController textEditingControllerName;

  late MobileScannerController scannerController;

  CheckerSettingsController checkerSettingsController = Get.put(
    CheckerSettingsController(),
  );

  FocusNode focusNode = FocusNode();

  setItemName(String? name) {
    itemName = name;
    List<ItemModel> items =
        itemsList!.where((item) => item.Item == name).toList();
    if (items.length == 1) {
      price = items[0].Price;
      unit = items[0].Unit;
    }
    update();
  }

  clearItemData() {
    itemName = "---";
    price = "";
    unit = "";
    update();
  }

  void gotBarcode(bool value) {
    gotBarcodeValue = value;

    update();
  }

  refreshItemValues() {
    itemName = "---";
    price = "";
    unit = "";
    update();
  }

  void focusField(bool value) {
    focus = value;
    textEditingController.reactive;
    update();
  }

  // getAllItemsFormDatabase() {
  //   SqfliteCall.getAllItems();
  //   update();
  // }

  void getAllItemsFormApi() async {
    try {
      // if (await checkInternet()) {
      statusRequest = StatusRequest.loading;
      update();

      ApiCall.baseURL =
          "http://${settingsController.serverName.text!}:${settingsController.port.text!}";
      ApiCall.initData();
      update();
      String price = settingsController.getPriceTypeForTranslationEn(
        settingsController.priceType.text,
      );
      final result = await ApiCall.getItemsData(
        url: '/ItemBarcodes/${price}',
        databaseName: settingsController.databaseName.text,
      );
      if (result.statusCode == 200 || result.statusCode == 201) {
        final jsonResponse = result.data;
        if (jsonResponse != "") {
          Iterable data = json.decode(jsonResponse.toString());
          itemsList = List<ItemModel>.from(
            data.map((model) => ItemModel.fromJson(model)),
          );
          statusRequest = StatusRequest.success;
          update();
        } else {
          statusRequest = StatusRequest.serverfailure;
          update();
        }
      }
      // } else {
      //   statusRequest = StatusRequest.offlinefailure;
      //   update();
      // }
    } catch (_) {
      statusRequest = StatusRequest.serverfailure;
      update();
    }
  }

  getNameData() {
    bool? onLine = myServices.sharedPreferences.getBool("connectionType");

    if (onLine != null) {
      String? scanOption = myServices.sharedPreferences.getString("scanType");
      if (scanOption != null) {
        if (scanOption == "Name" && onLine) {
          getAllItemsFormApi();
        }
        if (scanOption == "Name" && !onLine) //offline
        {
          SqfliteCall.createBatabaseAndTable();
          SqfliteCall.getData();
          if (SqfliteCall.items != null) {
            for (int i = 0; i < SqfliteCall.items.length; i++)
              itemsList!.add(SqfliteCall.items[i]);
          }
        }
      }
    }
  }

  @override
  void onInit() {
    if (myServices.sharedPreferences.getString("serverName") != null &&
        myServices.sharedPreferences.getString("port") != null &&
        myServices.sharedPreferences.getString("databaseName") != null &&
        myServices.sharedPreferences.getString("priceType") != null) {
      this.serverName = myServices.sharedPreferences.getString("serverName")!;
      this.port = myServices.sharedPreferences.getString("port")!;
      this.databaseName =
          myServices.sharedPreferences.getString("databaseName")!;
      this.priceType = myServices.sharedPreferences.getString("priceType")!;
    }
    // //Item Font Color
    //     if (myServices.sharedPreferences.getInt("itemFontColor") != null) {
    //       checkerSettingsController.setitemFontColor(
    //           Color(myServices.sharedPreferences.getInt("itemFontColor")!));
    //     } else {
    //       checkerSettingsController.setitemFontColor(AppColor.primaryColor);
    //     }

    // //Price Font Color
    //     if (myServices.sharedPreferences.getInt("priceFontColor") != null) {
    //       checkerSettingsController.setpriceFontColor(
    //           Color(myServices.sharedPreferences.getInt("priceFontColor")!));
    //       print(myServices.sharedPreferences.getInt("priceFontColor"));
    //     } else {
    //       checkerSettingsController.setpriceFontColor(Colors.white);
    //     }

    //     //price Background Color
    //     if (myServices.sharedPreferences.getInt("priceBckgroundColor") != null) {
    //       checkerSettingsController.setpriceBckgroundColor(
    //           Color(myServices.sharedPreferences.getInt("priceBckgroundColor")!));
    //     } else {
    //       checkerSettingsController.setpriceBckgroundColor(AppColor.primaryColor);
    //     }

    scannerController = MobileScannerController();
    textEditingController = TextEditingController();
    textEditingControllerName = TextEditingController();
    getNameData();
    // scannerStart();
    super.onInit();
  }

  updateDataStatus(StatusData dataStatus) {
    this.statusData = dataStatus;
    update();
  }

  StatusRequest statusRequest = StatusRequest.none;

  SettingsController settingsController = Get.put(SettingsController());

  //Get Data From Database
  getItemOffLineByFromTextEdit(String barcode) {
    SqfliteCall.getItemByBarcode(SqfliteCall.database!, barcode.toString());
    update();
  }

  getItemOfflineByBarcode(String barcode) {
    SqfliteCall.getItemByBarcode(SqfliteCall.database!, barcode.toString());
    update();
  }

  //Get Data From Api
  getItemOnlineByBarcode(String barcode) async {
    if (myServices.sharedPreferences.getString("serverName") != null &&
        myServices.sharedPreferences.getString("port") != null &&
        myServices.sharedPreferences.getString("databaseName") != null &&
        myServices.sharedPreferences.getString("priceType") != null) {
      serverName = myServices.sharedPreferences.getString("serverName")!;
      port = myServices.sharedPreferences.getString("port")!;
      databaseName = myServices.sharedPreferences.getString("databaseName")!;
      priceType = myServices.sharedPreferences.getString("priceType")!;
    }
    if (serverName != null && port != null && databaseName != null) {
      try {
        //  if (await checkInternet()) {
        //validate settings
        ///////////////////////////////////////////////////6214323025013
        ///

        ApiCall.baseURL = "http://${serverName!}:${port!}";
        ApiCall.initData();

        final result = await ApiCall.getItemsData(
          url: '/GetItemsByBarcodes/${priceType}/${barcode}',
          databaseName: databaseName,
        );
        if (result.statusCode == 200 || result.statusCode == 201) {
          final jsonResponse = result.data;
          Iterable data = json.decode(jsonResponse.toString());
          item = [];
          item = List<ItemModel>.from(
            data.map((model) => ItemModel.fromJson(model)),
          );
          if (item.isEmpty) {
            ItemModel item = ItemModel(Item: "", Price: null, Unit: "");

            setItemNameAndPriceAndUnit(item);

            print("Empty List");
            statusData = StatusData.fail;
            update();
          } else {
            setItemNameAndPriceAndUnit(item[0]);
            statusData = StatusData.none;

            update();
          }
        } else {
          statusRequest = StatusRequest.serverfailure;
          update();
        }
        // } else {
        //   statusRequest = StatusRequest.offlinefailure;
        //   update();
        // }
      } catch (_) {
        statusRequest = StatusRequest.failure;
        update();
      }
    } else {
      statusRequest = StatusRequest.serverfailure;
      update();
    }
  }

  void setItemNameAndPriceAndUnit(ItemModel item) async {
    this.itemName = item.Item;
    // if (item.Price != null && item.Price != "") {
    //   if (myServices.sharedPreferences.getInt("numberOfDigits") != null) {
    //     if (myServices.sharedPreferences.getInt("numberOfDigits") == 0) {
    //       this.price = appToStringAsFixed(item.Price!, 1);
    //     } else {
    //       this.price = roundToDecimals(double.parse(item.Price!),
    //               myServices.sharedPreferences.getInt("numberOfDigits")!)
    //           .toString();
    //     }
    //   }
    // } else
    //  this.price = "";
    if (item.Price != null) {
      if (item.Price!.isNotEmpty) {
        this.price = item.Price;
      } else {
        this.price = "";
      }
    } else
      this.price = "";

    print(price);
    this.unit = item.Unit;

    update();
    Future.delayed(Duration(seconds: 2));
  }

  // double getNumber(double input, {int precision = 2}) =>
  //     double.parse('$input'.substring(0, '$input'.indexOf('.') + precision));

  // DateTime time = DateTime.now(); // Here you can get your current local time
  //   time.add(Duration(minutes: 120));
  //   print(time);

  String appToStringAsFixed(String number, int afterDecimal) {
    print(number);
    return '${number.split('.')[0]}.${number.toString().split('.')[1].substring(0, afterDecimal)}';
  }

  String roundToDecimals(double value, int decimals) {
    final corr = 0.5 * pow(0.1, decimals);
    return (value + corr).toStringAsFixed(decimals);
  }

  int i = 0;
  addIndex() {
    i++;
    print(i.toString());
    update();
  }

  @override
  void onReady() {
    // scannerStart();
    // TODO: implement onReady
    // if (!checkerSettingsController.onLine) //offline
    //   SqfliteCall.createBatabaseAndTable();
    super.onReady();

    getNameData();
  }

  updateStatusRequest(StatusRequest status) {
    this.statusRequest = status;
    update();
  }
}
