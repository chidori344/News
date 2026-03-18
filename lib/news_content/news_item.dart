import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/my_theme.dart';

import '../model/news_response.dart';
import 'news_details_screen.dart';

class NewsItem extends StatelessWidget {
  News news;

  NewsItem({required this.news})
  { }@override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.pushNamed(context, NewsDetailsScreen.routName,arguments: news);
      },
      child: Container(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height*0.4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                  child: Image.network(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height*0.4,
                    fit: BoxFit.cover,
                    news.urlToImage ?? "",
                    errorBuilder: (context, error, stackTrace) {
                      // This catches the "unimplemented/invalid data" error from your logs
                      return Container(
                        color: Colors.grey[300],
                        child: Icon(Icons.broken_image, color: Colors.grey),
        
                      );
                    },
                  )
        
              ),
            ),
            SizedBox(height: 10),
            Text(news.author??'',
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
              fontSize: 14,
              color: MyTheme.greyColor
            ),
            ),
            SizedBox(height: 10),
            Text(news.title??'',
            style: Theme.of(context).textTheme.titleMedium
            ),
            SizedBox(height: 10),
            Text(news.publishedAt??'',textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontSize: 14,
                color: MyTheme.greyColor)
            ) ],
        ),
      ),
    );
  }
}
