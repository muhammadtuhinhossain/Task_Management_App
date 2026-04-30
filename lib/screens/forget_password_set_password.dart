import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/screens/login_screen.dart';
import '../provider/auth_provider.dart';
import '../utils/app_colors.dart';
import '../widget/screen_background.dart';

class ForgetPasswordSetPassword extends StatefulWidget {
  final String email;
  final String otp;
  const ForgetPasswordSetPassword({super.key, required this.email, required this.otp});

  @override
  State<ForgetPasswordSetPassword> createState() => _ForgetPasswordSetPasswordState();
}

class _ForgetPasswordSetPasswordState extends State<ForgetPasswordSetPassword> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  Future<void> _onTapConfirm() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }
    if (_passwordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Password too short')),
      );
      return;
    }

    final authProvider = context.read<AuthProvider>();
    final bool success = await authProvider.recoverResetPassword(
      widget.email,
      widget.otp,
      _passwordController.text,
    );

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Password reset successful!')),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Failed to reset password')),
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
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 150),
                Text('Set Password',
                    style: Theme.of(context).textTheme.titleLarge),
                Text('Minimum length password 8 character with letter and number combination',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.grey)),
                SizedBox(height: 10),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'New Password'),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'Confirm Password'),
                ),
                SizedBox(height: 20),
                FilledButton(
                  onPressed: isLoading ? null : _onTapConfirm,
                  child: isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text('Confirm'),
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
      ),
    );
  }
}


