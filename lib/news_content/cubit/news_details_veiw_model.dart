import 'package:bloc/bloc.dart';
import 'package:news_app/news_content/cubit/status.dart';

import '../../api/api_manager.dart';

class NewsDetailsVeiwModel extends Cubit<NewsStates>{
NewsDetailsVeiwModel():super(NewsLoadingState());
void getNewsBySourceId(String sourceId)async{
  try {
    emit(NewsLoadingState());
    var responce = await ApiManager.getNewsBySourceId(sourceId: sourceId);
  if(responce.status == 'error'){
    emit(NewsErrorState(errormessage: responce.message??'something went wrong'));
  }else if(responce.status == 'ok'){
    emit(NewsSuccessState(newsList: responce.articlesList??[]));
  }

  }catch(e){
    emit(NewsErrorState(errormessage: e.toString()));

  }
}
}