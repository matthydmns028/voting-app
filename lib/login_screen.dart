import 'package:flutter/material.dart';
import 'package:voting/assets.dart';
import 'package:voting/otp_screen.dart';
import 'package:voting/widget/custom_textfield.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Login', style: TextStyles.body),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset('assets/images/undraw_forgot-password_nttj.png'),
              const SizedBox(height: 24),
              Text(
                'Enter Login Codes',
                style: TextStyles.body.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextfield(
                controller: loginController,
                textInputType: TextInputType.number,
                textInputAction: TextInputAction.done,
                hint: 'Enter Login Codes',
                isObscure: true,
              ),
              const SizedBox(height: 8.0),
              Text('Didn\'t receive a code?', style: TextStyles.body),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder:  (context) => OtpScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 5.0),
                ),
                child: Text(
                  'Login',
                  style: TextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Dont have an account?', style: TextStyles.body,  textAlign: TextAlign.center,
              ),
             
              const SizedBox(height: 1),
              Text(
                'Sign Up!',
                style: TextStyles.body.copyWith(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
