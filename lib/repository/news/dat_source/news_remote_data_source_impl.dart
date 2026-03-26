import 'package:news_app/model/news_response.dart';
import 'package:news_app/repository/news/news_repository_contract.dart';

import '../../../api/api_manager.dart';

class NewsRemoteDataSourceImpl extends NewsRemoteDataSource {
  ApiManager apiManager;
  NewsRemoteDataSourceImpl(this.apiManager);
  @override
  Future<NewsResponse> getNewsBySourceId({String? sourceId, String? searchKeyWord}) async{
  var responce = await apiManager.getNewsBySourceId(sourceId: sourceId,searchKeyWord: searchKeyWord);
  return responce;
  }

}