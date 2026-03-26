import 'package:flutter/material.dart';

import '../api/api_manager.dart';
import '../model/news_response.dart';
import '../news_content/news_item.dart';

class NewsSearch extends SearchDelegate{
  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData(
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black, // Back button color
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          color: Colors.black, // Now you can see black text on white bg
          fontSize: 18,
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
   return [
     IconButton(onPressed: (){
       showResults(context);
     }, icon: Icon(Icons.search))
   ];
  }

  @override
  Widget? buildLeading(BuildContext context) {

    return IconButton(onPressed: (){
      Navigator.pop(context);
    }, icon: Icon(Icons.clear));
  }

  @override
  @override
  Widget buildResults(BuildContext context) {
    ApiManager? apiManager;

    // 1. Prevent the API call if the query is empty
    if (query.trim().isEmpty) {
      return const Center(
        child: Text("Please type a search keyword"),
      );
    }

    return FutureBuilder<NewsResponse>(

    // 2. Pass the query to your ApiManager
      future: apiManager!.getNewsBySourceId(searchKeyWord: query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // 3. Handle the "Missing Parameters" error from API
        if (snapshot.hasError || snapshot.data?.status != 'ok') {
          return Center(
            child: Text(snapshot.data?.message ?? "Search is too broad. Try a specific word."),
          );
        }

        var newsList = snapshot.data?.articlesList ?? [];
        if (newsList.isEmpty) {
          return const Center(child: Text("No results found."));
        }

        return ListView.builder(
          itemCount: newsList.length,
          itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },
        );
      },
    );
  }


  @override
  Widget buildSuggestions(BuildContext context) {
    // TODO: implement buildSuggestions
    return Center(
      child: Text(
        query.isEmpty ? "Search for news..." : "Searching for: $query",
        style: const TextStyle(fontSize: 18, color: Colors.grey),
      ),
    );
  }

}