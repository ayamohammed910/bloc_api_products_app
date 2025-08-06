import 'package:equatable/equatable.dart';

class RatingProductModel extends Equatable{
  @override
  // TODO: implement props
  List<Object?> get props => [rate,count];

  final num rate;
  final int count;

  RatingProductModel({required this.rate, required this.count});



  Map<String, dynamic> toMap() {
    return {
      'rate': rate,
      'count': count,
    };
  }

  // Create object from a Map
  factory RatingProductModel.fromMap(Map<String, dynamic> map) {
    return RatingProductModel(
      rate: map['rate'] as num,
      count: map['count'] as int,
    );
  }

}