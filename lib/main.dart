// TODO Implement this library.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:price_ckecker_app/lib/bindings/initial_bindings.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/core/localization/change_local.dart';
import 'package:price_ckecker_app/lib/core/localization/translation.dart';
import 'package:price_ckecker_app/lib/core/services/services.dart';
import 'package:price_ckecker_app/lib/data/datasource/api/api_call.dart';
import 'package:price_ckecker_app/lib/features/splashscreen/splash_screen.dart';
import 'package:price_ckecker_app/lib/route.dart';

//flutter build apk --release --tree-shake-icons --split-per-abi
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  ApiCall.initData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());

    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: '',
      locale: controller.language,
      theme: ThemeData(
        fontFamily: "PlayfairDisplay",
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColor.black,
          ),
          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: AppColor.black,
          ),
          bodyMedium: TextStyle(
            height: 2,
            color: AppColor.grey,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        primarySwatch: Colors.blue,
      ),
      home: // OnBoarding(),
          SplashScreen(),
      initialBinding: InitialBindings(),
      //  home: HomeScreen(),
      //  routes: routes,
      getPages: routes,
    );
  }
}
