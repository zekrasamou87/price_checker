import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/core/functions/check_internet.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';
import 'package:price_ckecker_app/lib/data/datasource/api/api_call.dart';

class SettingsController extends GetxController {
  late TextEditingController serverName;
  late TextEditingController port;
  late TextEditingController databaseName;
  late TextEditingController priceType;

  StatusRequest? statusRequest;
  List<String> priceTypes = [
    "Consumer",
    "Wholesale",
    "Retail",
    "Distributer",
    "Export",
    "SemiWholesale",
  ];
  getPriceTypeForTranslationEn(String price) {
    if (price == "مستهلك") {
      return "Consumer";
    }
    if (price == "جملة") {
      return "Wholesale";
    }
    if (price == "مفرق") {
      return "Retail";
    }
    if (price == "موزع") {
      return "Distributer";
    }
    if (price == "تصدير") {
      return "Export";
    }
    if (price == "نصف جملة") {
      return "SemiWholesale";
    }
    return price;
  }

  getPriceTypeTranslationAr(String? price) {
    if (price == "Consumer") {
      return "مستهلك";
    }
    if (price == "Wholesale") {
      return "جملة";
    }
    if (price == "Retail") {
      return "مفرق";
    }
    if (price == "Distributer") {
      return "موزع";
    }
    if (price == "Export") {
      return "تصدير";
    }
    if (price == "SemiWholesale") {
      return "نصف جملة";
    }
    return price;
  }

  String? serverNameValue;
  String? portValue;
  String? databaseNameValue;
  String? priceTypeValue;

  // SettingsData settingsData = SettingsData(Get.find());

  MyServices myServices = Get.find();
  // HomeScreenControllerImp homeScreenController =
  //     Get.put(HomeScreenControllerImp());

  // late GlobalKey<FormState> formstate = GlobalKey<FormState>();
  // GlobalKey<FormState> formstate2 = GlobalKey<FormState>();

  bool saveSettings = false;

  saveSettingInformation() {
    myServices.sharedPreferences.setString(
      "serverName",
      serverName.text.trim(),
    );
    myServices.sharedPreferences.setString("port", port.text.trim());
    myServices.sharedPreferences.setString(
      "databaseName",
      databaseName.text.trim(),
    );

    String price = getPriceTypeForTranslationEn(priceType.text.trim());
    myServices.sharedPreferences.setString("priceType", price);
    saveSettings = true;

    update();
  }

  checkConnection(String serverName, String port, String databaseName) async {
    try {
      statusRequest = StatusRequest.loading;
      print(" loading");
      update();

      //  if (await checkInternet()) {
      ApiCall.baseURL = "http://${serverName.trim()!}:${port.trim()!}";
      ApiCall.initData();

      final result = await ApiCall.testConnection(
        url: "/TestConnection", // From Api

        databaseName: databaseName,
      );
      if (result.statusCode == 200 || result.statusCode == 201) {
        final jsonResponse = result.data;
        if (jsonResponse.toString() != "") {
          Map data = json.decode(jsonResponse);
          print("==============================================");
          String message = data["Message"];
          print(message);
          if (message == "Success") {
            statusRequest = StatusRequest.success;
            print("Success");
            update();
          } else {
            statusRequest = StatusRequest.failure;
            print("fail ");
            update();
          }
        } else {
          statusRequest = StatusRequest.serverfailure;
          print("fail server");
          update();
        }
      } else {
        statusRequest = StatusRequest.offlinefailure;
        print("fail offline ");
        update();
      }
      // }
    } catch (_) {
      statusRequest = StatusRequest.failure;
      print("fail catch");
      update();
    }
  }

  @override
  void onInit() {
    saveSettings = false;
    serverName = TextEditingController();
    port = TextEditingController();
    databaseName = TextEditingController();
    priceType = TextEditingController();

    if (myServices.sharedPreferences.getString("serverName") != null &&
        myServices.sharedPreferences.getString("port") != null &&
        myServices.sharedPreferences.getString("databaseName") != null &&
        myServices.sharedPreferences.getString("priceType") != null) {
      this.serverName.text =
          myServices.sharedPreferences.getString("serverName")!;
      this.port.text = myServices.sharedPreferences.getString("port")!;
      this.databaseName.text =
          myServices.sharedPreferences.getString("databaseName")!;

      String? price = myServices.sharedPreferences.getString("priceType")!;

      String? sharedPrefLang = myServices.sharedPreferences.getString("lang");
      if (sharedPrefLang == "ar") {
        this.priceType.text = getPriceTypeTranslationAr(price);
      } else if (sharedPrefLang == "en") {
        this.priceType.text = price;
      }
      // this.priceType.text = price.tr;
    }

    statusRequest = StatusRequest.none;

    super.onInit();
  }

  getDataFromQR(String? qrData) {
    var splitText = qrData!.split(
      ",",
    ); // [Address:"10.147.20.250", Port:8080, DatabaseName:PalmyraDB]
    var Address = splitText[0].split(":");
    var addressValue = Address[1].toString();
    var port = splitText[1].split(":");
    var portValueFromQR = port[1].toString();
    var dbName = splitText[2].split(":");
    var dbNameValue = dbName[1].toString();
    //For settings Screen
    this.serverName.text = addressValue;
    this.port.text = portValueFromQR;
    this.databaseName.text = dbNameValue;

    String? sharedPrefLang = myServices.sharedPreferences.getString("lang");
    if (sharedPrefLang == "ar") {
      this.priceType.text = getPriceTypeTranslationAr(priceTypes[0]);
    } else if (sharedPrefLang == "en") {
      this.priceType.text = priceTypes[0];
    }
    // this.priceType.text = priceTypes[0];

    serverNameValue = addressValue;
    portValue = portValueFromQR;
    databaseNameValue = dbNameValue;

    if (sharedPrefLang == "ar") {
      priceTypeValue = getPriceTypeTranslationAr(priceTypes[0]);
    } else if (sharedPrefLang == "en") {
      priceTypeValue = priceTypes[0];
    }
    //  priceTypeValue =  priceTypes[0];
    statusRequest = StatusRequest.none;
    update();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void dispose() {
    serverName.dispose();
    port.dispose();
    databaseName.dispose();
    priceType.dispose();

    super.dispose();
  }

  setSaveSettings(bool value) {
    this.saveSettings = value;
    update();
  }
}
