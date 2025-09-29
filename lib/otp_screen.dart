import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:voting/assets.dart';
import 'package:voting/votingscreen2.dart';

class OtpScreen extends StatelessWidget {
   OtpScreen({super.key});

  String  validKey = '12345';
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('OTP Verification', style: TextStyles.body),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: _OtpUI(context),
    );
  }

  Widget _OtpUI(BuildContext context) {
    return SafeArea(
      child: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Text(
                  'VERIFICATION',
                  style: TextStyles.body.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Check your SMS messages, we sent you the codes!',
                  style: TextStyles.body.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            _buildPinput(),
            Text(
              'Didnt receive a code?',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w200,
                color: Colors.blue.shade600,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder:  (context) => VotingScreen2()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Send',
                style: TextStyles.body.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinput() {
    return Form(
      key: formKey,
      child: Column(
      children: [
        Pinput(
          length: 5,
          showCursor: true,
          defaultPinTheme: PinTheme(
            width: 56,
            height: 56,
            textStyle: TextStyles.body.copyWith(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            decoration: BoxDecoration(
              color: Colors.blue.shade200,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(20),
            ),
          ),

        ),
        TextButton(onPressed: () {
          formKey.currentState?.validate();
        }, 
        child: Text('Verify', style: TextStyles.body.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: Colors.grey.shade600,
        ),))
      ],
    )
    ); 
  }
}
