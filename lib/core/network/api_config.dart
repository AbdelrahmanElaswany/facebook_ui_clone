import 'package:dio/dio.dart';
import 'package:facebook_ui_clone/core/network/network_constants.dart';
class ApiCallsHelper {

  static late Dio dio; // ANY APIs Type Calls


  static init()
  {
    dio = Dio(
      BaseOptions(
        baseUrl: NetworkConstants.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
  }

  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String lang = 'en',
    String? token,
  }) async
  {
    dio.options.headers =
    {
      'lang':lang,
      'Authorization': 'Bearer $token'??'',
      'Accept': "application/json",
      'Content-Type': 'application/json',
    };

    return await dio.get(url, queryParameters: query,);
  }

  static Future<Response> postData({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String lang = 'en',
    String? token,
  }) async
  {
    dio.options.headers =
    {
      'lang':lang,
      'Authorization': 'Bearer $token'??'',
      'Content-Type': 'application/json',
      'Accept': "application/json",
    };

    return dio.post(url,
      queryParameters: query,
      data: data,
      options: Options(
          followRedirects: false,
          validateStatus: (status) { return status! < 500; }
      ),
    );
  }


}
