import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../api/api_manager.dart';
import '../model/news_response.dart';
import '../model/source_response.dart';
import 'new_veiw_model.dart';
import 'news_item.dart'; // Ensure you import your Source model

class NewsContainer extends StatefulWidget {
  final Source source; // 1. Data goes here
  final String? searchKeyWord;


  const NewsContainer({super.key, required this.source,this.searchKeyWord});

  @override
  State<NewsContainer> createState() => _NewsContainerState();
}

class _NewsContainerState extends State<NewsContainer> {
  NewsVeiwModel VeiwModel = NewsVeiwModel();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    VeiwModel.getNewsBySourceId(widget.source.id??'');
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context)=>VeiwModel,
      child: Consumer<NewsVeiwModel>(
      builder: (context,VeiwModel,child){
        if(VeiwModel.errorMessage!=null) {
          return Column(
            children: [
              Text(VeiwModel.errorMessage!),
              ElevatedButton(
                  onPressed: () {
                    VeiwModel.getNewsBySourceId(widget.source.id??'');
                  },
                  child: Text("try again")
              )
            ],
          );
        }else if(VeiwModel.newsList==null) {
          return Center(child: CircularProgressIndicator());
        }else{
          return ListView.builder(
            itemBuilder: (context, index) {
              return NewsItem(news: VeiwModel.newsList![index]);
            },
            itemCount: VeiwModel.newsList!.length,
          );
        }
        },
      )
    );
  }
}


//FutureBuilder<NewsResponse>(
//       // 2. Access source via "widget.source"
//       future: ApiManager.getNewsBySourceId(searchKeyWord: widget.searchKeyWord,sourceId: widget.source.id ),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (snapshot.hasError) {
//           return Column(
//             children: [
//               const Text('Something went wrong'),
//               ElevatedButton(
//                 onPressed: () => setState(() {}), // 3. Correct refresh logic
//                 child: const Text('Try again'),
//               )
//             ],
//           );
//         }
//
//         if (snapshot.data?.status != 'ok') {
//           return Center(child: Text(snapshot.data?.message ?? 'Error'));
//         }
//
//         var newsList = snapshot.data?.articlesList ?? []; // 4. Check your model property name
//         return ListView.builder(
//           itemBuilder: (context, index) {
//             return NewsItem(news: newsList[index]);
//           },
//           itemCount: newsList.length,
//
//         );
//       },
//     );