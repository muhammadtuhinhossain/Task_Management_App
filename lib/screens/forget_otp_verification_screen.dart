import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/screens/forget_password_set_password.dart';
import '../provider/auth_provider.dart';
import '../utils/app_colors.dart';
import '../widget/screen_background.dart';

class ForgetOtpVerificationScreen extends StatefulWidget {
  final String email;
  const ForgetOtpVerificationScreen({super.key, required this.email});

  @override
  State<ForgetOtpVerificationScreen> createState() => _ForgetOtpVerificationScreenState();
}

class _ForgetOtpVerificationScreenState extends State<ForgetOtpVerificationScreen> {
  final _pinController = TextEditingController();
  String _otp = '';

  Future<void> _onTapNext() async {
    if (_otp.length < 6) return;

    final authProvider = context.read<AuthProvider>();
    final bool success = await authProvider.recoverVerifyOtp(widget.email, _otp);

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ForgetPasswordSetPassword(
            email: widget.email,
            otp: _otp,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Invalid OTP')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 150),
              Text('Pin Verification',
                  style: Theme.of(context).textTheme.titleLarge),
              Text('A 6 digit verification pin will send to your email address',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.grey)),
              SizedBox(height: 10),
              Pinput(
                length: 6,
                controller: _pinController,
                keyboardType: TextInputType.number,
                onTap: (){
                  _pinController.clear();
                  _otp='';
                },
                onCompleted: (pin) {
                  _otp = pin;
                },
              ),
              SizedBox(height: 20),
              FilledButton(
                onPressed: isLoading ? null : _onTapNext,
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Icon(Icons.arrow_circle_right_outlined),
              ),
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
        ),
      ),
    );
  }
}


