import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_app/features/details/screens/details_screens.dart';
import 'package:news_app/features/home/widgets/custom_cardWidget.dart';
import 'package:news_app/features/search/data/search_services.dart';
import 'package:news_app/generated/locale_keys.g.dart';

class SearchResultScreen extends StatefulWidget {
  const SearchResultScreen({super.key, required this.category});

  final String category;

  @override
  State<SearchResultScreen> createState() => _SearchResultScreenState();
}

class _SearchResultScreenState extends State<SearchResultScreen> {

void _changeAppLanguage() {
    if (context.locale == const Locale('en')) {
      context.setLocale(const Locale('ar'));
    } else {
      context.setLocale(const Locale('en'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.search_results.tr()),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              _changeAppLanguage();
            },
            icon: Icon(Icons.language),
          ),
        ],
      ),
      body: FutureBuilder(
        future: SearchServices.getSearchArticles(search: widget.category, language: context.locale.languageCode),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            if (snapshot.data!.articles!.isNotEmpty) {
              return  ListView.builder(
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