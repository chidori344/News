import 'package:bloc/bloc.dart';
import 'package:news_app/news_content/cubit/status.dart';
import 'package:news_app/repository/news/news_repository_contract.dart';
import 'package:news_app/repository/news/repository/news_repository_impl.dart';

import '../../api/api_manager.dart';
import '../../repository/news/dat_source/news_remote_data_source_impl.dart';

class NewsDetailsVeiwModel extends Cubit<NewsStates>{
  late NewsRepositoryContract repositoryContract;
  late NewsRemoteDataSource remoteDataSource;
  late ApiManager apiManager;
NewsDetailsVeiwModel():super(NewsLoadingState()){

  apiManager = ApiManager();
  remoteDataSource = NewsRemoteDataSourceImpl(apiManager);
  repositoryContract = NewsRepositoryImpl(remoteDataSource);

}
void getNewsBySourceId(String sourceId)async{
  try {
    emit(NewsLoadingState());
    var responce = await repositoryContract.getNewsBySourceId(sourceId: sourceId);
  if(responce?.status == 'error'){
    emit(NewsErrorState(errormessage: responce!.message??'something went wrong'));
  }else if(responce?.status == 'ok'){
    emit(NewsSuccessState(newsList: responce!.articlesList??[]));
  }

  }catch(e){
    emit(NewsErrorState(errormessage: e.toString()));

  }
}
}