import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/bloc_observer.dart';
import 'package:news_app/my_theme.dart';
import 'category/category_details.dart';
import 'home/home_screen.dart';
import 'news_content/news_details_screen.dart';

void main(){
  Bloc.observer = MyBlocObserver();

  runApp(MyApp());
}

class MyApp  extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "news app",
      routes: {
        HomeScreen.routName:(context)=>HomeScreen(),
        NewsDetailsScreen.routName:(context)=>NewsDetailsScreen(),
      },
        initialRoute: HomeScreen.routName,
        theme: MyTheme.LightTheme,
    );
    }
  }
