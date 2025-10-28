import 'package:dio/dio.dart';
import 'package:training3/models/article_model.dart';

class NewsService {

  final Dio dio;

  NewsService(this.dio);


  Future<List <ArticleModel>> getNews()async {

    var response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&apiKey=93e9434d8c43487ca4e3db78263bd681&country=eg&category=general"
    );

    Map<String,dynamic> jsonData =response.data;
    List<dynamic> articles=jsonData['articles'];

    List <ArticleModel> articlesList = [];
    for (var article in articles){
      ArticleModel articleModel=ArticleModel(
          Image:article["urlToImage"],
          Title:article["title"],
          SubTitle:article["description"],

      );
      articlesList.add(articleModel);
    }

    return articlesList;
  }


  }
