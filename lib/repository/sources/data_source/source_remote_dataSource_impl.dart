import 'package:news_app/api/api_manager.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/repository/sources/source_repository_contract.dart';

class SourceRemoteDataSourceImpl extends SourceRemoteDataSource{
  ApiManager apiManager;
  SourceRemoteDataSourceImpl(this.apiManager);
  @override
  Future<SourceResponse?> getSourceByCategoryid(String categoryId) async{

    var responce = await apiManager.getSources(categoryId);
    return responce;

  }

}