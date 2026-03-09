import 'package:flutter/material.dart';
import 'package:task_managment_app/utils/app_colors.dart';

import '../widget/screen_background.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(child:
      Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 150,),
            Text('Join With Us',style: Theme.of(context).textTheme.titleLarge,),
            SizedBox(height: 10,),
            TextFormField(decoration: InputDecoration(hintText: 'Email'),),
            SizedBox(height: 10,),
            TextFormField(decoration: InputDecoration(hintText: 'First Name'),),
            SizedBox(height: 10,),
            TextFormField(decoration: InputDecoration(hintText: 'Last Name'),),
            SizedBox(height: 10,),
            TextFormField(decoration: InputDecoration(hintText: 'Mobile'),),
            SizedBox(height: 10,),
            TextFormField(decoration: InputDecoration(hintText: 'Password'),),
            SizedBox(height: 20,),

            FilledButton(onPressed: (){}, child: Icon(Icons.arrow_circle_right_outlined)),
            SizedBox(height: 20,),
            Center(
              child: RichText(text: TextSpan(
                text: 'Have account? ',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500),
                children: [
                  TextSpan(
                    text: 'Sing in',style: TextStyle(color: AppColor.Pcolor),
                  ),
                ]
              ),
              ),
            ),
          ],
        ),
      ),),
    );
  }
}
