import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_app/category/Category_Fragment.dart';
import 'package:news_app/my_theme.dart';

import '../category/category_details.dart';
import '../model/CategoryDm.dart';
import '../search/news_search.dart';
import '../setting_tab.dart';
import 'home_drawer.dart';

import 'home_drawer.dart';

class HomeScreen extends StatefulWidget {
static const  String routName= "home Screen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
            color: MyTheme.WhiteColor,
            child: Image.asset("assets/images/main_background.png",
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
            ))
        ,
    Scaffold(
      backgroundColor: Colors.transparent,
    appBar: AppBar(
    title: Text(selectedMenuItem==HomeDrawer.setting?'setting'
        :selectedCategory==null?"News App": selectedCategory!.title!,
      style: Theme.of(context).textTheme.titleLarge,
    ),
      actions:[
        IconButton(onPressed: (){
          showSearch(context: context, delegate: NewsSearch() );
        },
            icon: Icon(Icons.search, size :30)),
    
      ],
      iconTheme: IconThemeData(color: MyTheme.WhiteColor),

    ),
drawer: Drawer(
  child: HomeDrawer(onSideMenuItem: onSideMenuItem),

),
body: selectedMenuItem == HomeDrawer.setting ?
    SettingTab():

selectedCategory == null ?
CategoryFragment(onCategoryClick: onCategoryClick,):
      CategoryDetails(category: selectedCategory!),
    )

    ],

    );
  }
  CategoryDm? selectedCategory;
  void onCategoryClick(CategoryDm newSlectedCategory){
    selectedCategory=newSlectedCategory;
    setState(() {

    });

  }
  int selectedMenuItem = HomeDrawer.categories;

  void onSideMenuItem(int newSelectedMenuItem){
    selectedMenuItem = newSelectedMenuItem;
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {

    });
  }
}
