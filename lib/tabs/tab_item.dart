import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/my_theme.dart';

class TabItem extends StatelessWidget {
Source source;
TabItem({required this.source, required this.isSelected});
bool isSelected ;

  @override
  Widget build(BuildContext context) {
    return Container( 
      margin: EdgeInsets.only(top: 12),
      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            width: 3,
            color:Theme.of(context).primaryColor),
        color: isSelected? Theme.of(context).primaryColor : Colors.transparent,

      ),
      child: Text(source.name??"",
      style: isSelected ? Theme.of(context).textTheme.titleMedium?.copyWith(
          color: MyTheme.WhiteColor
      ) : Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).primaryColor
      ),
    )
    );
  }
}
