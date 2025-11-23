import 'dart:convert';

import 'package:http/http.dart'as http;
import 'package:store_app/helper/api.dart';
import 'package:store_app/model/store_model.dart';
class GetAllProductServices{
Future<List<StoreModel>> getAllProduct()async{
  
       List<dynamic>data=await Api().getData(url: 'https://fakestoreapi.com/products');
       List<StoreModel> storeList=[];
       for(int i=0;i<data.length;i++){
          StoreModel storeModel=StoreModel.fromJson(data[i]);
       storeList.add(storeModel);
       }
       return storeList;

   }

}