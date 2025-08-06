import 'package:api_products_bloc_app/models/product_model.dart';
import 'package:api_products_bloc_app/reposatory/product_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductLoading());
  ProductRepo productRepo= ProductRepo();


  getProductsData() async{
    try{
      Future.delayed(Duration(seconds: 5));
     final List<ProductModel>products= await productRepo.getProductData();
      emit(ProductLoaded(products));

    }
    catch (e){
      emit(ProductError(e.toString()));
    }



  }
}
