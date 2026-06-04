import 'package:price_ckecker_app/lib/core/class/crud.dart';
import 'package:price_ckecker_app/lib/linkapi.dart';

class SettingsData {
  Crud crud;
  SettingsData(this.crud);

  postdata(String username, String password) async {
    var response = await crud.postData(AppLink.login, {
      "username": username,
      "password": password,
    });
    return response.fold((l) => l, (r) => r);
  }

  getdata(String linkurl) async {
    var response = await crud.getData(linkurl);
    return response.fold((l) => l, (r) => r);
  }
}
