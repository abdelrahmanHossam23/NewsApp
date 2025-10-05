import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/core/networking/api_constants.dart';
import 'package:news_app/core/networking/dio_helper.dart';
import 'package:news_app/features/home/data/model/news_model.dart';

class HomeServices {
  static Future<NewsModel> getTopHeadlineArticle()async{
    try{
      final response = await DioHelper.getRequest(endPoint: ApiConstants.topHeadlines, query: {
      "apiKey": ApiConstants.APIKEY,
      "country": "us"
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