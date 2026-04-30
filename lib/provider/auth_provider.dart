import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../controller/auth_controller.dart';
import '../data/models/api_response.dart';
import '../data/models/user_model.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';

class AuthProvider extends ChangeNotifier{
  static String _accessTokenKey='token';
  static String _userModelKey='user-data';
  static final Logger _logger=Logger();
  String? errorMessage;
  bool isLoading = false;



  static String? accessToken;
  static UserModel? userModel;

    Future saveUserData(UserModel model, String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_accessTokenKey, token);
    await sharedPreferences.setString(_userModelKey, jsonEncode(model.toJson()));

    accessToken=token;
    userModel=model;
    _logger.i(accessToken);
    _logger.i(userModel);
    notifyListeners();
  }

    Future getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token=sharedPreferences.getString(_accessTokenKey);
    if(token !=null){
      accessToken = token;
      String? userData=sharedPreferences.getString(_userModelKey);
      userModel = UserModel.fromJson(jsonDecode(userData!));
    }
    _logger.i(token);
    _logger.i(userModel);
    notifyListeners();
  }

    Future<bool> isUserLoggedIn() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token=sharedPreferences.getString(_accessTokenKey);
    return token !=null;
  }

    Future<void> updateUserData(UserModel model) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_userModelKey, jsonEncode(model.toJson()));
    notifyListeners();
  }

    Future<void> cleanUserData(UserModel model) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
    notifyListeners();
  }

  _setLoading(bool value){
      isLoading=value;
      notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    Map<String, dynamic> requestBody={
      "email": email,
      "password": password,
    };
    _setLoading(true);

    final ApiResponse response=await ApiCaller.postRequest(
      URL: Urls.LoginUrl,
      body: requestBody,
    );
    _setLoading(false);

    if(response.isSuccess){
      UserModel model = UserModel.fromJson(response.responseData['data']);
      String accessToken = response.responseData['token'];
      await AuthController.saveUserData(model, accessToken);
      await saveUserData(model, accessToken);
      return true;
    }else{
      errorMessage=response.responseData['data'];
      notifyListeners();
      return false;
    }
  }

  Future<bool> signUp(String email, String firstName, String lastName, String mobile, String password) async {
    Map<String, dynamic> requestBody={
      "email":email,
      "firstName":firstName,
      "lastName":lastName,
      "mobile":mobile,
      "password":password,
    };
    _setLoading(true);
    final ApiResponse response=await ApiCaller.postRequest(
      URL: Urls.SingUpUrl,
      body: requestBody,
    );
    _setLoading(false);

    if(response.isSuccess){
      errorMessage='signUp success...';
      notifyListeners();
      return true;
    }else{
      errorMessage=response.responseData['data'];
      notifyListeners();
      return false;
    }
  }




  // Step 1: Email দিয়ে OTP পাঠাও
  Future<bool> recoverVerifyEmail(String email) async {
    _setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(
      URL: Urls.RecoverVerifyEmailURL(email),
    );
    _setLoading(false);

    if (response.isSuccess && response.responseData['status'] == 'success') {
      return true;
    } else {
      errorMessage = response.responseData['data'];
      notifyListeners();
      return false;
    }
  }

// Step 2: OTP verify করো
  Future<bool> recoverVerifyOtp(String email, String otp) async {
    _setLoading(true);
    final ApiResponse response = await ApiCaller.getRequest(
      URL: Urls.RecoverVerifyOtpURL(email, otp),
    );
    _setLoading(false);

    if (response.isSuccess && response.responseData['status'] == 'success') {
      return true;
    } else {
      errorMessage = response.responseData['data'];
      notifyListeners();
      return false;
    }
  }

// Step 3: নতুন password set করো
  Future<bool> recoverResetPassword(String email, String otp, String password) async {
    _setLoading(true);
    final ApiResponse response = await ApiCaller.postRequest(
      URL: Urls.RecoverResetPasswordURL,
      body: {
        "email": email,
        "OTP": otp,
        "password": password,
      },
    );
    _setLoading(false);

    if (response.isSuccess && response.responseData['status'] == 'success') {
      return true;
    } else {
      errorMessage = response.responseData['data'];
      notifyListeners();
      return false;
    }
  }

}