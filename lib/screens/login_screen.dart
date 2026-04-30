import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/screens/main_nav_screen.dart';
import 'package:task_managment_app/screens/sign_up_screen.dart';
import 'package:task_managment_app/widget/showSnackBar.dart';
import '../provider/auth_provider.dart';
import '../utils/app_colors.dart';
import '../widget/screen_background.dart';
import 'forget_password_email_verify.dart';
import 'package:task_managment_app/screens/forget_password_email_verify.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  // Future<void> _signIn() async {
  //   Map<String, dynamic> requestBody={
  //     "email":_emailController.text,
  //     "password":_passwordController.text,
  //   };
  //   setState(() {
  //     isLoading=true;
  //   });
  //   final ApiResponse response=await ApiCaller.postRequest(
  //     URL: Urls.LoginUrl,
  //     body: requestBody,
  //   );
  //   setState(() {
  //     isLoading=false;
  //   });
  //
  //   if(response.isSuccess){
  //     UserModel model=UserModel.fromJson(response.responseData['data']);
  //     String accessToken=response.responseData['token'];
  //     AuthController.saveUserData(model, accessToken);
  //     Navigator.push(context, MaterialPageRoute(builder: (context)=>MainNavScreen()));
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('signIn success...'))
  //     );
  //   }else{
  //     ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(response.responseData['data']))
  //     );
  //   }
  // }

  Future<void> _signIn()async{
    final authProvider=context.read<AuthProvider>();
    final bool success=await authProvider.signIn(_emailController.text, _passwordController.text);

    if(success){
      showSnackbar(context, 'Login success....!');
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MainNavScreen()));
    }else{
      showSnackbar(context, authProvider.errorMessage.toString());
    }
  }


  void _onTapSignUp() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SignUpScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 150),
                  Text(
                    'Get Started With',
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
                  FilledButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _signIn();
                      }
                    },
                    child: Icon(Icons.arrow_circle_right_outlined),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Column(
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ForgetPasswordEmailVerify(),
                              ),
                            );
                          },
                          child: Text('Forget password'),
                        ),
                        RichText(
                          text: TextSpan(
                            text: "Don't have an account? ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            children: [
                              TextSpan(
                                text: 'Sing Up',
                                style: TextStyle(color: AppColor.Pcolor),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = _onTapSignUp,
                              ),
                            ],
                          ),
                        ),
                      ],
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
