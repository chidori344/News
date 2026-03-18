import 'dart:ui';

import 'package:news_app/my_theme.dart';

class CategoryDm {
  String? id;
  String? title;
  String? image;
  Color? color ;
  CategoryDm ({required this.id,required this.title,
    required this.image,required this.color});
  static List<CategoryDm> getCategories(){
    return [
      /*
         general health science technology */
      CategoryDm(id: "sports", title: "sports", image: 'assets/images/ball.png', color: MyTheme.redColor),
      CategoryDm(id: 'general', title: 'general', image:  'assets/images/environment.png', color: MyTheme.blueColor),
      CategoryDm(id: 'health', title: 'health', image: 'assets/images/health.png', color: MyTheme.pinkColor),

      CategoryDm(id: "business", title: "business", image: 'assets/images/bussines.png', color: MyTheme.brownColor),
      CategoryDm(id: "entertainment", title: "entertainment", image: 'assets/images/environment.png', color: MyTheme.primaryLight),
        CategoryDm(id: 'science', title: "science", image: 'assets/images/science.png', color: MyTheme.yellowColor),
      CategoryDm(id: 'technology', title: 'technology', image: 'assets/images/science.png', color: MyTheme.darkBlueColor),
    ];
  }
}