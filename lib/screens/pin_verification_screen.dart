import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:task_managment_app/screens/set_password_screen.dart';
import 'package:task_managment_app/screens/sign_up_screen.dart';

import '../utils/app_colors.dart';
import '../widget/screen_background.dart';

class PinVerificationScreen extends StatefulWidget {
  const PinVerificationScreen({super.key});

  @override
  State<PinVerificationScreen> createState() => _PinVerificationScreenState();
}

class _PinVerificationScreenState extends State<PinVerificationScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 150,),
            Text('Pin Verification',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text('A 6 digit verification pin will send to your email address',
            ),

            SizedBox(height: 10,),

            Pinput(
              length: 6,
              onCompleted: (pin){
                print("Enter Pin: $pin");
              },
            ),

            SizedBox(height: 20,),
            FilledButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SetPasswordScreen()));
            }, child: Icon(Icons.arrow_circle_right_outlined,)),
            SizedBox(height: 20,),

                Center(
                  child: RichText(text: TextSpan(
                      text: "have account? ",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500),
                      children:[
                        TextSpan(
                          text: 'Sing in',style: TextStyle(color: AppColor.Pcolor),
                        ),
                      ]
                  )),
                )
          ],
        ),
      ),),
    );
  }
}
