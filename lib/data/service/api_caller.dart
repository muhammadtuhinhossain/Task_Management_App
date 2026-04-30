import 'dart:convert';

import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:task_managment_app/controller/auth_controller.dart';
import 'package:task_managment_app/data/models/api_response.dart';

class ApiCaller{
  static final Logger _logger=Logger();
  static Future<ApiResponse>getRequest({required String URL})async{
    try{
      _logRequest(URL);
      Uri uri=Uri.parse(URL);

      print(AuthController.accessToken);
      Response response=await get(uri, headers: {
        'token':  AuthController.accessToken?? ''
      });
      _logger.i(response.body);
      if(response.statusCode == 200){
        return ApiResponse(responseCode: 200, responseData: jsonDecode(response.body), isSuccess: true);
      }else{
        return ApiResponse(responseCode: response.statusCode, responseData: jsonDecode(response.body), isSuccess: false);
      }
    }catch(e){
      return ApiResponse(responseCode: -1, responseData: null, isSuccess: false,errorMessage: e.toString());
    }
  }

  static Future<ApiResponse>postRequest({required String URL,Map<String, dynamic>?body})async{
    try{
      _logRequest(URL, body: body);

      print(AuthController.accessToken);
      Uri uri=Uri.parse(URL);
      Response response=await post(uri, headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        'token':  AuthController.accessToken?? ''
      },
        body: body !=null? jsonEncode(body):null,
      );
      _logger.i(response.body);
      if(response.statusCode == 200 || response.statusCode == 201){
        return ApiResponse(responseCode: response.statusCode, responseData: jsonDecode(response.body), isSuccess: true);
      }else{
        return ApiResponse(responseCode: response.statusCode, responseData: jsonDecode(response.body), isSuccess: false);
      }
    }catch(e){
      return ApiResponse(responseCode: -1, responseData: null, isSuccess: false,errorMessage: e.toString());
    }
  }

  static void _logRequest(String URL,{Map<String,dynamic>? body}){
    _logger.i(
        'URL=>$URL\n'
            'Body=>$body\n',
    );
  }
}

