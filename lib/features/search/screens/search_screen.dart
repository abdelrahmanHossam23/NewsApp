import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/logic/debouncer.dart';
import 'package:news_app/features/details/screens/details_screens.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/screens/home_screen.dart';
import 'package:news_app/features/home/widgets/custom_cardWidget.dart';
import 'package:news_app/features/search/data/search_services.dart';
import 'package:news_app/generated/locale_keys.g.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {}); // rebuilds when text changes
    });
  }

  List<ArticleModel> articles = [];
  bool _isLoading = false;
  Debouncer debouncer = Debouncer(Duration(microseconds: 500));

  void callApi({required String search}) async {
    setState(() {
      _isLoading = true;
    });

    final response = await SearchServices.getSearchArticles(
      search: search,
      language: context.locale.languageCode,
    );
    articles = response.articles!;

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.search_results.tr()),
        centerTitle: true,
        leading: SizedBox(),
        actions: [
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.8,
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                suffixIcon:
                    controller.text.isNotEmpty
                        ? IconButton(
                          icon: Icon(Icons.cancel),
                          onPressed: () {
                            controller.clear();
                            setState(() {});
                          },
                        )
                        : SizedBox(),
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
              ),
              onChanged: (text) {
                debouncer.call((){
                  callApi(search: text);
                });
              },
            ),
          ),
          IconButton(onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
          }, icon: Text(LocaleKeys.cancel.tr())),
        ],
      ),
      body:
          _isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  DetailsScreens(articleModel: articles[index]),
                        ),
                      );
                    },
                    child: CustomCardWidget(
                      title: articles[index].title!,
                      subtitle:
                          '${articles[index].author!}, ${articles[index].publishedAt!}',
                      imageUrl: articles[index].urlToImage,
                    ),
                  );
                },
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.vertical,
              ),
    );
  }
}
