import 'package:news_app/model/source_response.dart';

abstract class SourceStatus {}
class SourceLoadingState extends SourceStatus{}
class SourceSuccessState extends SourceStatus{
  List<Source> sourcesList;
  SourceSuccessState({required this.sourcesList});
}
class SourceErrorState extends SourceStatus{
  String errormessage;
  SourceErrorState({required this.errormessage});
}
