import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/networking/api_constants.dart';
import 'package:news_app/core/networking/dio_helper.dart';
import 'package:news_app/core/utils/app_color.dart';
import 'package:news_app/features/details/screens/details_screens.dart';
import 'package:news_app/features/home/data/home_services/home_services.dart';
import 'package:news_app/features/home/widgets/custom_cardWidget.dart';
import 'package:news_app/features/home/widgets/custom_carosil_widget.dart';
import 'package:news_app/features/home/widgets/custom_category_button_widget.dart';
import 'package:news_app/features/search/screens/search_result_screen.dart';
import 'package:news_app/features/search/screens/search_screen.dart';
import 'package:news_app/generated/locale_keys.g.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _changeAppLanguage() {
    if (context.locale == const Locale('en')) {
      context.setLocale(const Locale('ar'));
    } else {
      context.setLocale(const Locale('en'));
    }
  }

  @override
  void initState() {
    DioHelper.getRequest(
      endPoint: ApiConstants.topHeadlines,
      query: {"apiKey": ApiConstants.APIKEY, "country": "us"},
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.appBarColor,
        toolbarHeight: 90.h,
        leading: Row(
          children: [
            SizedBox(width: 20.w),
            Text(
              LocaleKeys.explore.tr(),
              style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        leadingWidth: 150.w,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen()));
            },
            icon: SvgPicture.asset("assets/svgs/search.svg"),
          ),
          IconButton(
            onPressed: () {
              _changeAppLanguage();
            },
            icon: Icon(Icons.language),
          ),
        ],
      ),
      body: FutureBuilder(
        future: HomeServices.getTopHeadlineArticle(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            if (snapshot.data!.articles!.isNotEmpty) {
              return SizedBox(
                width: MediaQuery.sizeOf(context).width,
                child: Column(
                  children: [
                    SizedBox(height: 20.h),
                    SizedBox(
                      height: 40.h,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        physics: BouncingScrollPhysics(),
                        children: [
                          CustomCategoryButton(
                            text: LocaleKeys.travel.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => SearchResultScreen(
                                        category: "Travel",
                                      ),
                                ),
                              );
                            },
                          ),
                          CustomCategoryButton(
                            text: LocaleKeys.business.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => SearchResultScreen(
                                        category: "Business",
                                      ),
                                ),
                              );
                            },
                          ),
                          CustomCategoryButton(
                            text: LocaleKeys.entertainment.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => SearchResultScreen(
                                        category: "Entertainment",
                                      ),
                                ),
                              );
                            },
                          ),
                          CustomCategoryButton(
                            text: LocaleKeys.technology.tr(),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => SearchResultScreen(
                                        category: "Technology",
                                      ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    CustomCarosilWidget(
                      title: snapshot.data!.articles![0].title!,
                      subtitle:
                          '${snapshot.data!.articles![0].author!}, ${snapshot.data!.articles![0].publishedAt!}',
                      imageUrl: snapshot.data!.articles![0].urlToImage,
                    ),
                    SizedBox(height: 20.h),
                    Expanded(
                      child: ListView.builder(
                        itemCount: snapshot.data!.articles!.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreens(articleModel: snapshot.data!.articles![index],)));
                            },
                            child: CustomCardWidget(
                              title: snapshot.data!.articles![index].title!,
                              subtitle:
                                  '${snapshot.data!.articles![index].author!}, ${snapshot.data!.articles![index].publishedAt!}',
                              imageUrl:
                                  snapshot.data!.articles![index].urlToImage,
                            ),
                          );
                        },
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.vertical,
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Text("There is no articles");
            }
          }
          return Text("Something went wrong");
        },
      ),
    );
  }
}
