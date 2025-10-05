import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/home/data/model/news_model.dart';

class DetailsScreens extends StatelessWidget {
  const DetailsScreens({super.key, required this.articleModel});

  final ArticleModel articleModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Stack(
          children: [
            CachedNetworkImage(
              height: 350.h,
              imageUrl:
              articleModel.urlToImage ??
                  'https://fatstacksblog.com/wp-content/uploads/2019/11/Person-writing-article-nov26.jpg',
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 320.h,
              child: Container(
                height: MediaQuery.sizeOf(context).height,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40.r)
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30.h,),
                       Text(
                    articleModel.title ?? "",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                   SizedBox(height: 10.h,),
                  Text(
                    '${articleModel.author}, ${articleModel.publishedAt}' ,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 25.h,),
                  Text(
                     articleModel.description ?? "",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}