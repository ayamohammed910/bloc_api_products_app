import 'package:api_products_bloc_app/models/rating_product_model.dart';
import 'package:equatable/equatable.dart';

class ProductModel extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [id,title,description,
    price,category,image,ratingProductModel];

  final int id;
  final String title;
  final String description;
  final num price;
  final String category;
  final image;
  final RatingProductModel ratingProductModel;

  ProductModel(
      {required this.id,
        required this.title,
        required this.description,
        required this.price,
        required this.category,
        required this.image,
        required this.ratingProductModel});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'image': image,
      'rating': ratingProductModel.toMap(), // Convert nested object to Map
    };
  }

  // Create object from a Map
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as int,
      title: map['title'] as String,
      description: map['description'] as String,
      price: map['price'] as num,
      category: map['category'] as String,
      image: map['image'] as String,
      ratingProductModel: RatingProductModel.fromMap(map['rating']), // Convert nested Map to object
    );
  }

}