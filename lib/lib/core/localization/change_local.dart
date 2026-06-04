import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';

class LocaleController extends GetxController {
  Locale? language;
  List<String> options = ["Arabic", "English"];
  String? currentOption;

  MyServices myServices = Get.find();

  changeLang(String langcode) {
    Locale locale = Locale(langcode);
    myServices.sharedPreferences.setString("lang", langcode);
    if (langcode == "ar") {
      currentOption = "Arabic";
    } else if (langcode == "en") {
      currentOption = "English";
    }
    update();
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedPrefLang = myServices.sharedPreferences.getString("lang");
    if (sharedPrefLang == "ar") {
      language = const Locale("ar");
      currentOption = "Arabic";
    } else if (sharedPrefLang == "en") {
      language = const Locale("en");
      currentOption = "English";
    } else {
      language = Locale(Get.deviceLocale!.languageCode);
      currentOption = "";
    }
    super.onInit();
  }
}
