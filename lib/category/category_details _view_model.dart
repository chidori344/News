import 'package:flutter/cupertino.dart';

import '../api/api_manager.dart';
import '../model/source_response.dart';

class CategoryDetailsViewModel extends ChangeNotifier {
  // todo: hold data - handle logic
  List <Source>? SourcesList;
  String? errorMessage;
  void getSourcesByCatigoryId(String categoryId)async{
errorMessage=null;
SourcesList=null;
notifyListeners();
    try{
      var responce = await ApiManager.getSources(categoryId);
      if(responce.status == 'error'){
        errorMessage= responce.message;
      }else{
        SourcesList = responce.sourcesList;
      }
    }catch(e){
      errorMessage = e.toString();
    }
notifyListeners();
  }
}