import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_managment_app/screens/sign_up_screen.dart';

import '../utils/app_colors.dart';
import '../widget/screen_background.dart';
import 'forget_password_email_verify.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  void _onTapSignUp(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpScreen()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 150,),
            Text('Get Started With',
            style: Theme.of(context).textTheme.titleLarge,
            ),

            SizedBox(height: 10,),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Email',
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Password',
              ),
            ),

            SizedBox(height: 20,),
            FilledButton(onPressed: (){}, child: Icon(Icons.arrow_circle_right_outlined,)),
            SizedBox(height: 20,),
            Center(
              child: Column(
                children: [
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgetPasswordEmailVerify()));
                  }, child: Text('Forget password')),
                  RichText(text: TextSpan(
                    text: "Don't have an account? ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500),
                    children:[
                      TextSpan(
                        text: 'Sing Up',style: TextStyle(color: AppColor.Pcolor),
                        recognizer: TapGestureRecognizer()..onTap=_onTapSignUp,
                      ),
                    ]
                  ))
                ],
              ),
            )
          ],
        ),
      ),),
    );
  }
}
