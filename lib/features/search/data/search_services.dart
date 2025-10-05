import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/core/networking/api_constants.dart';
import 'package:news_app/core/networking/dio_helper.dart';
import 'package:news_app/features/home/data/model/news_model.dart';

class SearchServices {
  static Future<NewsModel> getSearchArticles({required String search, required String language})async{
    try{
      final response = await DioHelper.getRequest(endPoint: ApiConstants.everything, query: {
      "apiKey": ApiConstants.APIKEY,
      "q": search,
      "language": language
    });

    if(response.statusCode == 200){
      NewsModel newsModel = NewsModel.fromJson(response.data);
      return newsModel;
    }
    return NewsModel();
    }on DioException catch(e){
      log("get Top Headline Article error ${e.message}");

      return NewsModel();
    }
   
  }
}