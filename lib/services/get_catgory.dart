import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:store_app/helper/api.dart';

import '../model/store_model.dart';
class GetCatgory{
  Future< List<StoreModel>> getAllProduct({required String catgoryName})async{

    List<dynamic> data=await Api().getData(url: 'https://fakestoreapi.com/products/category/$catgoryName');

        List<StoreModel> storeList=[];
        for(int i=0;i<data.length;i++){
          StoreModel storeModel=StoreModel.fromJson(data[i]);
          storeList.add(storeModel);
        }
        return storeList;

    }

}