import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/tabs/tab_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../api/api_manager.dart';
import '../model/CategoryDm.dart';
import '../model/source_response.dart';
import 'cubit/category_details_view_model.dart';
import 'cubit/status.dart';

class CategoryDetails extends StatefulWidget {
  static const String routName = "category details";
  CategoryDm category;

  CategoryDetails({required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  CategoryDetailsViewModel viewModel = CategoryDetailsViewModel();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getSourceByCategoryId(widget.category.id!);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryDetailsViewModel, SourceStatus>(
      bloc: viewModel,
      builder: (context, state) {
        if (state is SourceLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          );
        } else if (state is SourceErrorState) {
          return Column(
            children: [
              Text(state.errormessage),
              ElevatedButton(
                onPressed: () {
                  viewModel.getSourceByCategoryId(widget.category.id!);
                  setState(() {});
                },
                child: Text("try again"),
              ),
            ],
          );
        } else if (state is SourceSuccessState) {
          return TabContainer(sourcesList: state.sourcesList ?? []);
        } else {
          return Container();
        }
      },
    );
  }
}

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
//         return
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
