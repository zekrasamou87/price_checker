import 'package:price_ckecker_app/lib/core/class/crud.dart';
import 'package:price_ckecker_app/lib/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdata(String username, String password) async {
    var response = await crud.postData(AppLink.login, {
      "username": username,
      "password": password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
