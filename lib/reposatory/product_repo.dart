import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductRepo {
  getProductData () async{
    var url =
    Uri.https('fakestoreapi.com', 'products');

    // Await the http get response, then decode the json-formatted response.
    var response = await http.get(url);
   if (response.statusCode==200)
     {
       final List<dynamic> list =jsonDecode(response.body);
       return list.map((json) => ProductModel.fromMap(json)).toList();

     }
   else {
     throw Exception('fail to get Data');
   }

  }
}