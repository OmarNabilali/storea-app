import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/model/store_model.dart';
import 'package:store_app/services/put_update_product.dart';
import 'package:store_app/view/widgets/custom_button.dart';
import 'package:store_app/view/widgets/custom_text.dart';

class UpdateProduct extends StatefulWidget {
  const UpdateProduct({super.key});
  static const String updateRoute = 'update';

  @override
  State<UpdateProduct> createState() => _UpdateProductState();
}

class _UpdateProductState extends State<UpdateProduct> {
  String? productName, desc, image, price;
  int? id;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    StoreModel store = ModalRoute.of(context)!.settings.arguments as StoreModel;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Update Product',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: ListView(
            children: [
              SizedBox(height: 20),
              CustomTextForm(
                onChanged: (value) {
                  productName = value;
                },
                hintText: 'update productName',
              ),

              SizedBox(height: 15),
              CustomTextForm(
                onChanged: (value) {
                  price = value;
                },
                inputType: TextInputType.number,
                hintText: 'update price',
              ),
              SizedBox(height: 15),
              CustomTextForm(
                onChanged: (value) {
                  desc = value;
                },
                hintText: 'update description',
              ),
              SizedBox(height: 15),
              CustomTextForm(
                onChanged: (value) {
                  image = value;
                },
                hintText: 'update image',
              ),
              SizedBox(height: 20),
              CustomButton(
                buttonName: 'update product',
                onPressed: () async {
                  isLoading = true;
                  setState(() {});
                  try {
                    await updateProduct(store);
                    print('success');
                    print(store.price);
                  } catch (e) {
                    print(e.toString());
                  }
                  isLoading = false;
                  setState(() {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> updateProduct(StoreModel store) async {
    await PutUpdateProduct().updateProduct(
      id: store.id,
      title: productName == null ? store.title : productName!,
      price: price == null ? store.price.toString() : price!,
      description: desc == null ? store.description : desc!,
      image: image == null ? store.image : image!,
      category: store.category,

    );
  }
}
