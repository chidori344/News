import '../../model/news_response.dart';

abstract class NewsStates{}
class NewsLoadingState extends NewsStates{}
class NewsErrorState extends NewsStates{
  String errormessage;
  NewsErrorState({required this.errormessage});
}
class NewsSuccessState extends NewsStates{
  List<News> newsList;
  NewsSuccessState({required this.newsList});

}