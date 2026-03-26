import 'package:news_app/model/news_response.dart';

abstract class NewsRepositoryContract {
  Future<NewsResponse?>getNewsBySourceId({String? sourceId, String? searchKeyWord});
}
abstract class NewsRemoteDataSource{
  Future<NewsResponse?>getNewsBySourceId({String? sourceId, String? searchKeyWord});
}
abstract class NewsLocalDataSource{}
abstract class NewsCacheDataSource{}