import 'dart:convert';

import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/class/statusrequest.dart';
import 'package:price_ckecker_app/lib/data/datasource/api/api_call.dart';
import 'package:price_ckecker_app/lib/data/datasource/sqflite/sqflite_call.dart';
import 'package:price_ckecker_app/lib/data/model/itemmodel.dart';
import 'package:price_ckecker_app/lib/features/settings/controller/settings_controller.dart';

class LoadingController extends GetxController {
  int index = 0;
  int length = 0;
  int? stopIndex = 0;
  List<ItemModel> items = [];
  bool stop = false;

  SettingsController settingsController = Get.put(SettingsController());
  StatusRequest statusRequest = StatusRequest.none;

  updateStatusRequest(StatusRequest status) {
    this.statusRequest = status;
    update();
  }

  setStopIndex(int? indx) {
    this.stopIndex = indx;
    update();
  }

  setstop(bool val) {
    this.stop = val;
    update();
  }

  addIndex(int indx) {
    for (int j = 0; j < length; j++) {
      index = indx;
      update();
      if (index == length! - 1) {
        statusRequest = StatusRequest.success;
        update();
      }
    }
  }

  void getAllItemsFormApi() async {
    try {
      //  if (await checkInternet()) {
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
          items = List<ItemModel>.from(
            data.map((model) => ItemModel.fromJson(model)),
          );
          if (items.isNotEmpty) {
            length = items.length;
            stopIndex = length;
            update();
          }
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

  void saveItemsToDatabase(List<ItemModel> items, int indx) async {
    SqfliteCall.deleteAllData();
    // index = 0;

    for (int i = 0; i < indx; i++) {
      await SqfliteCall.insertData(model: items[i]);

      update();
    }

    // else {
    //   SqfliteCall.insertData(model: items[i]);
    //   update();
    // }
  }

  initValues() {
    index = 0;
    length = 0;
    stopIndex = 0;
    items = [];
    stop = false;
    getAllItemsFormApi();
  }

  @override
  void onInit() {
    initValues();
    super.onInit();
  }
}
