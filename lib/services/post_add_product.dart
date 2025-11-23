import 'dart:convert';

import 'package:store_app/helper/api.dart';
import 'package:store_app/model/store_model.dart';

class PostAddProduct {
  Future<dynamic> postAddProduct({
    required String title,
    required String price,
    required String description,
    required String image,
    required String category,
  }) async {
    Map<String, dynamic> data = await Api().PostRequest(
      url: 'https://fakestoreapi.com/products',
      body: {
        'title': title,
       'price': price,
        'description': description,
        'image': image,
        'category': category,
      },
    );
    return StoreModel.fromJson(data);
  }
}
