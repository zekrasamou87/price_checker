import 'package:dio/dio.dart';

class ApiCall {
  static Dio _dio = Dio();

  static String? baseURL = "";
  static void initData() {
    _dio = Dio(BaseOptions(
      baseUrl: '$baseURL',
      receiveDataWhenStatusError: true,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ));
  }

  static Future<Response> getData(
      {required String url, Map<String, dynamic>? query}) async {
    return await _dio.get(url, queryParameters: query);
  }

  static Future<Response> postData(
      {required String url, data, Map<String, dynamic>? query}) async {
    return await _dio.post(url, data: data);
  }
//*****************

  static Future<Response> getItemsData({
    required String url,
    Map<String, dynamic>? query,
    String? databaseName,
  }) async {
    Response response;
    _dio.options.headers = {
      'DatabaseName': databaseName,
      "Accept": "application/json",
      "Content-type": "application/json",
    };

    // try {
    response = await _dio.get(url, queryParameters: query);
    print(response);
    // } on DioException catch (e) {
    //   return e.response!;
    // }
    return response;
  }

  static Future<Response> testConnection({
    required String url,
    Map<String, dynamic>? query,
    String? databaseName,
  }) async {
    Response response;
    _dio.options.headers = {
      'DatabaseName': databaseName,
      "Accept": "application/json",
      "Content-type": "application/json",
    };

    // try {
    response = await _dio.get(url, queryParameters: query);
    print(response);
    // } on DioException catch (e) {
    //   return e.response!;
    // }
    return response;
  }

  static userLogin() {
    //  print("this is login");
    // emit(LoginLoadingState());

    mypostData(url: '/api/login', data: {
      'Username': 'Clauda',
      'Password': '1234567890',
      'DatabaseName': 'PalmyraDB002',
    }).then((value) {
      print('this is loign ' + value.data["Token"]);
    }).catchError((onError) {
      print(onError.toString());
    });
  }

  static Future<Response> mypostData({
    required String url,
    data,
    Map<String, dynamic>? query,
  }) async {
    //print("this token in post data" + "$token");
    Response response;
    // _dio.options.headers = {
    //   'Authorization': "Bearer " + "$token",
    //   "Content-Type": "application/json",
    // };
    // try {
    response = await _dio.post(
      url,
      data: data,
      queryParameters: query,
    );

    print(response.data);
    if (response.statusCode == 200) {
      return response;
    }

    // } on DioException catch (e) {
    //   return e.response!;
    // }
    return response;
  }
}
