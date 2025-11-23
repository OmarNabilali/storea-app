import 'package:store_app/helper/api.dart';
import 'package:store_app/model/store_model.dart';

class PutUpdateProduct {
  Future<StoreModel> updateProduct({
    required int id,
    required String title,
    required String price,
    required String description,
    required String image,
    required String category,
  }) async {
    print('id : $id');
    final data = await Api().putRequest(
      url: 'https://fakestoreapi.com/products/$id',
      body: {
        'title': title,
        'price': double.parse(price),
        'description': description,
        'image': image,
        'category': category,
      },
    );

    return StoreModel.fromJson(data);
  }
}
