import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/screens/forget_otp_verification_screen.dart';
import '../provider/auth_provider.dart';
import '../widget/screen_background.dart';
import '../utils/app_colors.dart';

class ForgetPasswordEmailVerify extends StatefulWidget {
  const ForgetPasswordEmailVerify({super.key});

  @override
  State<ForgetPasswordEmailVerify> createState() => _ForgetPasswordEmailVerifyState();
}

class _ForgetPasswordEmailVerifyState extends State<ForgetPasswordEmailVerify> {
  final TextEditingController _emailController = TextEditingController();

  Future<void> _onTapNext() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;

    final authProvider = context.read<AuthProvider>();
    final bool success = await authProvider.recoverVerifyEmail(email);

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ForgetOtpVerificationScreen(email: email),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Something went wrong')),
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
              Text('Your Email Address',
                  style: Theme.of(context).textTheme.titleLarge),
              Text('A 6 digit verification pin will send to your email address',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.grey)),
              SizedBox(height: 10),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(hintText: 'Email'),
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



