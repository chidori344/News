import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:news_app/model/source_response.dart';

import 'api_constants.dart';
import '../model/news_response.dart';

class ApiManager{
static Future<SourceResponse> getSources(String categoryId,) async{
  /*
  https://newsapi.org/v2/top-headlines/sources?apiKey=d7c3238c0023499fa90151e750bbb445
   */
  /*
   */
  Uri url = Uri.https(ApiConstants.baseUrl,ApiConstants.sourcesApi,{
    'apiKey':'d7c3238c0023499fa90151e750bbb445',
    'category': categoryId,
  });
  try{
    var response =await http.get(url);
    var bodyString =response.body; ///string
    var json =jsonDecode(bodyString); /// jason
    return SourceResponse.fromJson(json);
  }catch(e){
    throw e ;
  }

  }
static Future<NewsResponse> getNewsBySourceId({String? sourceId, String? searchKeyWord}) async {
  // Create a map for parameters and only add them if they aren't null or empty
  Map<String, dynamic> queryParameters = {
    'apiKey': 'd7c3238c0023499fa90151e750bbb445',
  };

  if (sourceId != null && sourceId.isNotEmpty) {
    queryParameters['sources'] = sourceId;
  }

  if (searchKeyWord != null && searchKeyWord.isNotEmpty) {
    queryParameters['q'] = searchKeyWord;
  }

  Uri url = Uri.https(ApiConstants.baseUrl, ApiConstants.newsApi, queryParameters);

  try {
    var response = await http.get(url);
    var json = jsonDecode(response.body);
    return NewsResponse.fromJson(json);
  } catch (e) {
    rethrow; // Better than 'throw e' as it preserves the stack trace
  }
}

}