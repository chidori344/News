import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/category/cubit/status.dart';
class CategoryDetailsViewModel extends Cubit<SourceStatus> {
CategoryDetailsViewModel() : super(SourceLoadingState());
 void getSourceByCategoryId(String categoryId)async{
   try{
     emit(SourceLoadingState());
     var responce =await ApiManager.getSources(categoryId);
   if(responce.status=='error'){
   emit(SourceErrorState( errormessage: responce.message??'something went wrong '));
   }else{
   emit(SourceSuccessState(sourcesList: responce.sourcesList!)) ;
   }
   }catch(e){
     emit(SourceErrorState(errormessage: e.toString()));

   }
 }

}