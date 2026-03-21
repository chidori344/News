import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../api/api_manager.dart';
import '../model/news_response.dart';

class NewsVeiwModel extends ChangeNotifier{
List<News>? newsList;
String? errorMessage;

  void getNewsBySourceId(String sourceId)async{
    newsList=null;
    errorMessage=null;
    notifyListeners();

   try{
     var response =await ApiManager.getNewsBySourceId(sourceId: sourceId);
   if (response.status == null){
     errorMessage = response.message;
   }else{
     newsList=response.articlesList;

   }
   }catch(e){
     errorMessage=e.toString();
   }
   notifyListeners();
   }
  }

