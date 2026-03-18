import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/news_content/news_container.dart';
import 'package:news_app/tabs/tab_item.dart';

import '../model/source_response.dart';

class TabContainer extends StatefulWidget {
List<Source> sourcesList;

TabContainer({required this.sourcesList });

  @override
  State<TabContainer> createState() => _TabContainerState();
}

class _TabContainerState extends State<TabContainer> {
int selectedIndex =0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
length: widget.sourcesList.length ,
      child: Column(
        children: [
          TabBar(
            onTap: (index){
              selectedIndex=index;
              setState(() {

              });
            },
            isScrollable: true,
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              tabAlignment: TabAlignment.start ,

              tabs: widget.sourcesList.map((source)=> TabItem(
                source: source,
                isSelected: selectedIndex==widget.sourcesList.indexOf(source)
              )).toList()
          ),
          Expanded(
            child: NewsContainer(
              // Adding this Key forces a fresh fetch when the ID changes
              key: Key(widget.sourcesList[selectedIndex].id ?? 'default'),
              source: widget.sourcesList[selectedIndex],
            ),
          )

        ],
      )
    );
  }
}
