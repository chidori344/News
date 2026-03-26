import 'package:news_app/model/source_response.dart';
import 'package:news_app/repository/sources/source_repository_contract.dart';

class SourceRepositoryImpl extends SourceRepositoryContract{
  SourceRemoteDataSource remoteDataSource;
  SourceRepositoryImpl(this.remoteDataSource);
  @override
  Future<SourceResponse?> getSourceByCategoryid(String categoryId) {
return remoteDataSource.getSourceByCategoryid(categoryId);

  }

}