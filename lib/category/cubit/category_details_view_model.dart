import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/category/cubit/status.dart';
import 'package:news_app/repository/sources/data_source/source_remote_dataSource_impl.dart';

import '../../repository/sources/repository/source_repository_impl.dart';
import '../../repository/sources/source_repository_contract.dart';
class CategoryDetailsViewModel extends Cubit<SourceStatus> {
  late SourceRepositoryContract repositoryContract;
  late SourceRemoteDataSource remoteDataSource;
  late ApiManager apiManager;

CategoryDetailsViewModel() : super(SourceLoadingState()){

  apiManager=ApiManager();
  remoteDataSource =SourceRemoteDataSourceImpl(apiManager);
  repositoryContract=  SourceRepositoryImpl(remoteDataSource);



}
 void getSourceByCategoryId(String categoryId)async{
   try{
     emit(SourceLoadingState());
     var responce =await repositoryContract.getSourceByCategoryid(categoryId);
   if(responce?.status=='error'){
   emit(SourceErrorState( errormessage: responce!.message??'something went wrong '));
   }else{
   emit(SourceSuccessState(sourcesList: responce!.sourcesList!)) ;
   }
   }catch(e){
     emit(SourceErrorState(errormessage: e.toString()));

   }
 }

}