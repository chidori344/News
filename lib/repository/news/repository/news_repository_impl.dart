import '../../../model/news_response.dart';
import '../news_repository_contract.dart';

class NewsRepositoryImpl extends NewsRepositoryContract {
  final NewsRemoteDataSource remoteDataSource;
  // Consider adding a LocalDataSource for offline viewing of Al Thuraya reports
  // final NewsLocalDataSource localDataSource; 

  NewsRepositoryImpl(this.remoteDataSource);

  @override
  Future<NewsResponse?> getNewsBySourceId({String? sourceId, String? searchKeyWord}) async {
    try {
      // 1. Fetch from remote
      final response = await remoteDataSource.getNewsBySourceId(
          sourceId: sourceId,
          searchKeyWord: searchKeyWord
      );

      // 2. Here you could save to local database for offline use
      return response;
    } catch (e) {
      // 3. Handle errors (No internet, Server down)
      print("Repository Error: $e");
      return null;
    }
  }
}
