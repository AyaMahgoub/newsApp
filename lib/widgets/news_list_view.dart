import 'package:dio/src/dio.dart';
import 'package:flutter/material.dart';
import 'package:training3/models/article_model.dart';
import 'package:training3/services/news_service.dart';
import 'news_tile.dart';

class NewsListView extends StatefulWidget {
  const NewsListView({
    super.key,
  });

  @override
  State<NewsListView> createState() => _NewsListViewState();
}


class _NewsListViewState extends State<NewsListView> {
  List <ArticleModel>articles=[];

  bool isloading=true;
  @override
  void initState() {
    super.initState();
    getgeneralneaw();


  }
  Future<void> getgeneralneaw() async {
    articles=await NewsService(Dio()).getNews();
    setState(() {});
    isloading=false;


  }

  @override
  Widget build(BuildContext context) {
    return isloading
      ? const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()))
      : SliverList(
      delegate: SliverChildBuilderDelegate(
        childCount: 10,
        (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: NewsTile(
              articleModel: articles[index],
            ),
          );
        },
      ),
    );
  }


}
