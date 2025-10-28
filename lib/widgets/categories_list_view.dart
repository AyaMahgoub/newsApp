import 'package:flutter/material.dart';
import '../models/category_model.dart';
import 'category_card.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    super.key,
  });

  final List<CategoryModel> categories = const [
    CategoryModel(
      image: 'assets/img.png',
      categoryName: 'Busniess',
    ),
    CategoryModel(
      image: 'assets/img_1.png',
      categoryName: 'Entertaiment',
    ),
    CategoryModel(
      image: 'assets/img_2.png',
      categoryName: 'Health',
    ),
    CategoryModel(
      image: 'assets/img_3.png',
      categoryName: 'Science',
    ),
    CategoryModel(
      image: 'assets/img_4.png',
      categoryName: 'Technology',
    ),
    CategoryModel(
      image: 'assets/img_5.png',
      categoryName: 'Sports',
    ),
    CategoryModel(
      image: 'assets/technology.jpeg',
      categoryName: 'General',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryCard(
              category: categories[index],
            );
          }),
    );
  }
}
