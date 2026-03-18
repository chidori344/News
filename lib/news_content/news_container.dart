import 'package:flutter/material.dart';
import '../api/api_manager.dart';
import '../model/news_response.dart';
import '../model/source_response.dart';
import 'news_item.dart'; // Ensure you import your Source model

class NewsContainer extends StatefulWidget {
  final Source source; // 1. Data goes here
  final String? searchKeyWord;


  const NewsContainer({super.key, required this.source,this.searchKeyWord});

  @override
  State<NewsContainer> createState() => _NewsContainerState();
}

class _NewsContainerState extends State<NewsContainer> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse>(
      // 2. Access source via "widget.source"
      future: ApiManager.getNewsBySourceId(searchKeyWord: widget.searchKeyWord,sourceId: widget.source.id ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Column(
            children: [
              const Text('Something went wrong'),
              ElevatedButton(
                onPressed: () => setState(() {}), // 3. Correct refresh logic
                child: const Text('Try again'),
              )
            ],
          );
        }

        if (snapshot.data?.status != 'ok') {
          return Center(child: Text(snapshot.data?.message ?? 'Error'));
        }

        var newsList = snapshot.data?.articlesList ?? []; // 4. Check your model property name
        return ListView.builder(
          itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },
          itemCount: newsList.length,

        );
      },
    );
  }
}
