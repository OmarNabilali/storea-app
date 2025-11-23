import 'package:flutter/material.dart';
import 'package:store_app/services/get_all_product_services.dart';
import 'package:store_app/view/screens/update_product.dart';

import 'view/screens/store_view.dart';

void main(){
  GetAllProductServices().getAllProduct();
  runApp(StoreApp());
}


class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        StoreView.storeRoute:(context)=>StoreView(),
        UpdateProduct.updateRoute:(context)=>UpdateProduct(),
      },
      debugShowCheckedModeBanner: false,
      home: StoreView(),
    );
  }
}
