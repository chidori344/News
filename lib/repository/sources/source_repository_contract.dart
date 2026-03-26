import 'package:news_app/model/source_response.dart';

abstract class SourceRepositoryContract {
 Future<SourceResponse?> getSourceByCategoryid(String categoryId);
}
abstract class SourceRemoteDataSource{
  Future<SourceResponse?> getSourceByCategoryid(String categoryId);
}
abstract class SourceLocalDataSource{}
abstract class SourceCacheDataSource{}