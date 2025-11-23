import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class Api {
  Map<String,String>headers={};
  Future<dynamic> getData({required String url,@required String? token}) async {
    if(token!=null){
      headers.addAll({
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
      });
    }
    http.Response response = await http.get(Uri.parse(url),headers: headers);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'there is an error in status code ${response.statusCode}',
      );
    }
  }

  Future<dynamic> PostRequest({
    required Map<String, String> body,
    required String url,
    @required String? token,
  }) async {
    Map<String, String>headers = {};
    if (token != null) {
      headers.addAll({
        'Content-Type': 'application/x-www-form-urlencoded',
        'Accept': 'application/json',
      });
    }
    http.Response response = await http.post(
      Uri.parse(url),
      body: body,
      headers: headers,
    );
    print('url = $url , body = $body  ');
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      print(data);
      return data;
    } else {
      throw Exception(
        'there is an error in status code ${response.statusCode}',
      );
    }
  }

  Future<dynamic> putRequest({required Map<String, dynamic> body, required String url}) async {
    final response = await http.put(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
      body: jsonEncode(body),
    );
    if (response.statusCode >= 200 && response.statusCode < 300) return jsonDecode(response.body);
    throw Exception('Error: ${response.statusCode}');
  }

}
