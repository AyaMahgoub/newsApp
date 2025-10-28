class ArticleModel{

  final String? Image;
  final String Title;
  final String? SubTitle;

  ArticleModel({required this.Image, required this.Title, required this.SubTitle});

  @override
  String toString() {
    return 'Title: $Title\nSubtitle: $SubTitle\nImage: $Image';
  }


}