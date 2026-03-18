import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/model/CategoryDm.dart';

class CategoryItem extends StatelessWidget {
  CategoryDm categoryDm;
  int index;


  CategoryItem({required this.categoryDm, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: categoryDm.color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(index % 2 == 0 ? 20 : 0),
          bottomRight: Radius.circular(index % 2 != 0 ? 20 : 0),
        ),
      ),
      child: Column(
        children: [
          Image.asset("${categoryDm.image}",
            height: MediaQuery.of(context).size.height * 0.15,),
          Text(
            '${categoryDm.title}',
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
