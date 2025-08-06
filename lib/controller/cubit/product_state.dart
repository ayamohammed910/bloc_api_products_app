part of 'product_cubit.dart';

@immutable
sealed class ProductState extends Equatable{

  ProductState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class ProductLoading extends ProductState {
  ProductLoading();
}

final class ProductLoaded extends ProductState {
  final List<ProductModel> productList;
  ProductLoaded( this.productList);

  @override
  // TODO: implement props
  List<Object?> get props => [productList];
}

final class ProductError extends ProductState {
  final String? error_message;

  ProductError(this.error_message);

  @override
  // TODO: implement props
  List<Object?> get props => [error_message];
}
