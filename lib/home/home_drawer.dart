import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/home/home_screen.dart';
import 'package:news_app/my_theme.dart';

class HomeDrawer extends StatelessWidget {
Function onSideMenuItem ;
  HomeDrawer({required this.onSideMenuItem});
  static const int categories =1;
  static const int setting =2;


  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
                vertical: MediaQuery.of(context).size.height*0.06),

            width: double.infinity,
            decoration: BoxDecoration(color: MyTheme.primaryLight,
            ),
            child: Text("News App !",
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,),

          ),
          SizedBox(height: 15,),
          InkWell(
            onTap: (){
              onSideMenuItem(HomeDrawer.categories);
            },
            child: Row(
              children: [
                SizedBox(width: 10,),
                Icon(Icons.list,color: MyTheme.blackColor, size: 25,),
                SizedBox(width: 5),
                Text("Category",style: Theme.of(context).textTheme.titleMedium,)
              ],
            ),
          ),
          SizedBox(height: 5,),
          InkWell(
            onTap: (){
              onSideMenuItem(HomeDrawer.setting);
            }  ,
            child: Row(
              children: [
                SizedBox(width: 10,),
                Icon(Icons.settings,color: MyTheme.blackColor, size: 25,),
                SizedBox(width: 5),
                Text("Settings",style: Theme.of(context).textTheme.titleMedium,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
