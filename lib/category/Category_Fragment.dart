import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/category/Category_Item.dart';
import 'package:news_app/model/CategoryDm.dart';

class CategoryFragment extends StatelessWidget {
var categoruList = CategoryDm.getCategories();
Function onCategoryClick;
CategoryFragment({required this.onCategoryClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Pick your category \n of interest",
          style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.start
            ,
          ),
          SizedBox(height: 15),
          Expanded(
            child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15

            ),
              itemBuilder: ( context,  index) {
              return InkWell(
                onTap: (){
                  onCategoryClick(categoruList[index]);
                },
                  child:
                  CategoryItem(categoryDm: categoruList[index], index: index));
              },
              itemCount: categoruList.length,
            ),
          )
        ],
      ),
    );
  }
}
