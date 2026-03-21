import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/tabs/tab_container.dart';
import 'package:provider/provider.dart';

import '../api/api_manager.dart';
import '../model/CategoryDm.dart';
import '../model/source_response.dart';
import 'category_details _view_model.dart';

class CategoryDetails extends StatefulWidget {
  static const String routName = "category details";
  CategoryDm category;
  CategoryDetails({required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  CategoryDetailsViewModel VeiwModel = CategoryDetailsViewModel();
  @override
  void initState() {
    super.initState();
    VeiwModel.getSourcesByCatigoryId(widget.category.id!);
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context){
        return VeiwModel ;
      },
      child: Consumer<CategoryDetailsViewModel>(
          builder: (context,VeiwModel, child){
            if(VeiwModel.errorMessage!=null){
              return Column(
                children: [
                  Text(VeiwModel.errorMessage!),
               ElevatedButton(
                   onPressed: (){
                     VeiwModel.getSourcesByCatigoryId(widget.category.id!);
                   },
                   child: Text("try again"))
                ],
              );

            } else if(VeiwModel.SourcesList==null){
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).primaryColor,
                ),
              );
            }else{
              return TabContainer(sourcesList: VeiwModel.SourcesList!);
            }
          }
      ),
    );

    //   Scaffold(
    //   body: FutureBuilder<SourceResponse>(
    //     future: ApiManager.getSources(widget.category.id ?? '',),
    //     builder: (context, snapshot) {
    //       if (snapshot.connectionState == ConnectionState.waiting) {
    //         return Center(
    //           child: CircularProgressIndicator(
    //             color: Theme.of(context).primaryColor,
    //           ),
    //         );
    //       } else if (snapshot.hasError) {
    //         ///client
    //         return Column(
    //           children: [
    //             Text("somthing went wrong"),
    //             ElevatedButton(
    //               onPressed: () {
    //                 ApiManager.getSources(widget.category.id!,);
    //                 setState(() {
    //
    //                 });
    //               },
    //               child: Text("try again"),
    //             ),
    //           ],
    //         );
    //       }
    //
    //       /// server has response
    //       if (snapshot.data?.status != 'ok') {
    //         return Column(
    //           children: [
    //             Text(snapshot.data?.message ?? ''),
    //             ElevatedButton(
    //               onPressed: () {
    //                 ApiManager.getSources(widget.category.id!);
    //               },
    //               child: Text("try again"),
    //             ),
    //           ],
    //         );
    //       }
    //
    //       ///data status source
    //       var sourceList = snapshot.data?.sourcesList ?? [];
    //       return TabContainer(sourcesList: sourceList);
    //     },
    //   ),
    // );
  }
}
