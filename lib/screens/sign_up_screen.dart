import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/data/models/api_response.dart';
import 'package:task_managment_app/provider/auth_provider.dart';
import 'package:task_managment_app/utils/app_colors.dart';
import 'package:task_managment_app/utils/urls.dart';
import 'package:task_managment_app/widget/showSnackBar.dart';

import '../data/service/api_caller.dart';
import '../widget/screen_background.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isLoading = false;

  _clearTextField() {
    _emailController.clear();
    _firstNameController.clear();
    _lastNameController.clear();
    _mobileController.clear();
    _passwordController.clear();
  }

  Future<void> _signUp()async{
    final authProvider=context.read<AuthProvider>();

    final bool success=await authProvider.signUp(
        _emailController.text,
        _firstNameController.text,
        _lastNameController.text,
        _mobileController.text,
        _passwordController.text,
    );
    if(success){
      showSnackbar(context, 'SignUp success....!');
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
    }else{
      showSnackbar(context, authProvider.errorMessage.toString());
    }
  }

  // Future<void> _signUp() async {
  //   Map<String, dynamic> requestBody={
  //     "email":_emailController.text,
  //     "firstName":_firstNameController.text,
  //     "lastName":_lastNameController.text,
  //     "mobile":_mobileController.text,
  //     "password":_passwordController.text,
  //   };
  //   setState(() {
  //     isLoading=true;
  //   });
  //   final ApiResponse response=await ApiCaller.postRequest(
  //       URL: Urls.SingUpUrl,
  //     body: requestBody,
  //   );
  //   setState(() {
  //     isLoading=false;
  //   });
  //
  //   if(response.isSuccess){
  //     _clearTextField();
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('signUp success...'))
  //     );
  //   }else{
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(response.responseData['data']))
  //     );
  //   }
  // }

  void _onTapLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 150),
                  Text(
                    'Join With Us',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),

                  SizedBox(height: 10),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(hintText: 'Email'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your Email';
                      } else {
                        return null;
                      }
                    },
                  ),

                  SizedBox(height: 10),
                  TextFormField(
                    controller: _firstNameController,
                    decoration: InputDecoration(hintText: 'First Name'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your first name';
                      } else {
                        return null;
                      }
                    },
                  ),

                  SizedBox(height: 10),
                  TextFormField(
                    controller: _lastNameController,
                    decoration: InputDecoration(hintText: 'Last Name'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your last name';
                      } else {
                        return null;
                      }
                    },
                  ),

                  SizedBox(height: 10),
                  TextFormField(
                    controller: _mobileController,
                    decoration: InputDecoration(hintText: 'Mobile'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your mobile';
                      } else if (value.length != 11) {
                        return 'Please currect phone mobile';
                      }
                    },
                  ),

                  SizedBox(height: 10),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(hintText: 'Password'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter your password';
                      } else {
                        return null;
                      }
                    },
                  ),
                  SizedBox(height: 20),

                  isLoading
                      ? Center(child: CircularProgressIndicator())
                      : FilledButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                            _signUp();
                            }
                          },
                          child: Icon(Icons.arrow_circle_right_outlined),
                        ),
                  SizedBox(height: 20),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: 'Have account? ',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: 'Sing in',
                            style: TextStyle(color: AppColor.Pcolor),
                            recognizer: TapGestureRecognizer()
                              ..onTap = _onTapLogin,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
