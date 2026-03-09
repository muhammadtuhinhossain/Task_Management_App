import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_managment_app/screens/sign_up_screen.dart';

import '../utils/app_colors.dart';
import '../widget/screen_background.dart';
import 'confirm_password_screen.dart';
import 'forget_password_email_verify.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 150),
              Text(
                'Set Password',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              Text(
                'Minimum length password 8 character with latter and number combination',
              ),

              SizedBox(height: 10),
              TextFormField(decoration: InputDecoration(hintText: 'Password')),
              SizedBox(height: 10),
              TextFormField(
                decoration: InputDecoration(hintText: 'Confirm Password'),
              ),

              SizedBox(height: 20),
              FilledButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ConfirmPasswordScreen()));
              }, child: Text('Confirm')),
              SizedBox(height: 20),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: "have account? ",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(
                        text: 'Sing in',
                        style: TextStyle(color: AppColor.Pcolor),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
