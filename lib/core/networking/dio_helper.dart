import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/core/networking/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  static Dio? dio;

  static initDio(){
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true
        )
    );
    dio!.interceptors.add(PrettyDioLogger());
  }

  static Future getRequest({required String endPoint, required Map<String, dynamic> query}) async{
    try{
      final response = await dio!.get(endPoint, queryParameters: query);
      return response;
    }catch(e){
      log("get request error ${e.toString()}");
    }
  }
}