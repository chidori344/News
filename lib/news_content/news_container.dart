import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/news_content/cubit/news_details_veiw_model.dart';
import '../api/api_manager.dart';
import '../model/news_response.dart';
import '../model/source_response.dart';
import 'cubit/status.dart';
import 'news_item.dart'; // Ensure you import your Source model

class NewsContainer extends StatefulWidget {
  final Source source; // 1. Data goes here
  final String? searchKeyWord;

  const NewsContainer({super.key, required this.source, this.searchKeyWord});

  @override
  State<NewsContainer> createState() => _NewsContainerState();
}

class _NewsContainerState extends State<NewsContainer> {
  NewsDetailsVeiwModel viewModel = NewsDetailsVeiwModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getNewsBySourceId(widget.source.id!);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsDetailsVeiwModel, NewsStates>(
      bloc: viewModel,
      builder: (context, state) {
        if (state is NewsLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          );
        } else if (state is NewsErrorState) {
          return Column(
            children: [
              const Text('Something went wrong'),
              ElevatedButton(
                onPressed: () {
                  viewModel.getNewsBySourceId(widget.source.id!);
                },
                child: const Text('Try again'),
              ),
            ],
          );
        } else if (state is NewsSuccessState) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return NewsItem(news: state.newsList[index]);
            },
            itemCount: state.newsList.length,
          );
        }
        return Container();
      },
    );
  }
}

//
// FutureBuilder<NewsResponse>(
// // 2. Access source via "widget.source"
// future: ApiManager.getNewsBySourceId(searchKeyWord: widget.searchKeyWord,sourceId: widget.source.id ),
// builder: (context, snapshot) {
// if (snapshot.connectionState == ConnectionState.waiting) {
// return const Center(child: CircularProgressIndicator());
// }
//
// if (snapshot.hasError) {
// return
// }
//
// if (snapshot.data?.status != 'ok') {
// return Center(child: Text(snapshot.data?.message ?? 'Error'));
// }
//
// var newsList = snapshot.data?.articlesList ?? []; // 4. Check your model property name
// return ListView.builder(
// itemBuilder: (context, index) {
// return NewsItem(news: newsList[index]);
// },
// itemCount: newsList.length,
//
// );
// },
// );
