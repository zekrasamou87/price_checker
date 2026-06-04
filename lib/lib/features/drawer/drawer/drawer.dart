import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:price_ckecker_app/lib/core/constant/color.dart';
import 'package:price_ckecker_app/lib/features/language/view/change_language.dart';
import '../../settings/controller/settings_controller.dart';
import '../../about_us/view/about_us.dart';
import '../../checker_settings/checker_settings.dart';
import '../../license/license.dart';
import 'package:get/get.dart';
import '../../settings/view/settings.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsController controller = Get.put(SettingsController());

    return Drawer(
      shadowColor: AppColor.primaryColor,
      elevation: 6,
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: Column(
        children: [
          Container(
            //height: 80,
            child:
                MediaQuery.of(context).orientation == Orientation.portrait
                    ? const DrawerHeader(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: AssetImage('assets/images/logo.gif'),
                          fit: BoxFit.contain,
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Text('', style: TextStyle(fontSize: 9)),
                      ),
                    )
                    : Container(),
          ),
          // ListTile(
          //   leading: Icon(
          //     Icons.settings,
          //     color: AppColor.primaryColor,
          //   ),
          //   title: const Text('Settings',
          //       style: TextStyle(
          //           color: Colors.black, fontWeight: FontWeight.bold)),
          //   onTap: () {
          //     Navigator.push(context,
          //         MaterialPageRoute(builder: (builder) => SettingsPage()));
          //   },
          // ),
          // Container(
          //   height: 40,
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     image: DecorationImage(
          //       image: AssetImage('assets/images/logo.gif'),
          //       fit: BoxFit.contain,
          //     ),
          //   ),
          // ),
          Expanded(
            flex: 4,
            child: ListView(
              primary: false,
              shrinkWrap: true,
              children: [
                ListTile(
                  leading: Icon(Icons.settings, color: AppColor.primaryColor),
                  title: Text(
                    "connection_settings".tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    // controller.loadItemsFromApi(
                    //     controller.serverName,
                    //     controller.port,
                    //     controller.databseName,
                    //     controller.priceType);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (builder) => SettingsPage()),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.barcode_reader,
                    color: AppColor.primaryColor,
                  ),
                  title: Text(
                    "checker_settings".tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (builder) => SettingsCheckerPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.person_2, color: AppColor.primaryColor),
                  title: Text(
                    'about_us'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (builder) => AboutUs()),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.book_outlined,
                    color: AppColor.primaryColor,
                  ),
                  title: Text(
                    'license'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (builder) => LicenseScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.language, color: AppColor.primaryColor),
                  title: Text(
                    'changelanguage'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (builder) => ChangeLanguage()),
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "update_copyright".tr,
                        style: TextStyle(fontSize: 12),
                      ),
                      Text("version".tr, style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
