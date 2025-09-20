// import 'package:firebase_auth/firebase_auth.dart';
import 'package:chatapp/Screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.number,
    required this.countryCode,
    this.verificationId,
  });
  final String? verificationId;
  final String number;
  final String countryCode;
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  //! Comented this code because firebase phone number auth in my region dont work

  // final FirebaseAuth auth = FirebaseAuth.instance;
  // bool isLoading = false;

  // void signInWithOTP(String otpCode) async {
  //   setState(() {
  //     isLoading = true;
  //   });

  //   try {
  //     final credential = PhoneAuthProvider.credential(
  //       verificationId: widget.verificationId!,
  //       smsCode: otpCode,
  //     );
  //     await auth.signInWithCredential(credential);
  //     setState(() {
  //       isLoading = false;
  //     });
  //     _showSuccessDialog();
  //   } on FirebaseAuthException catch (e) {
  //     setState(() {
  //       isLoading = false;
  //     });
  //     _showErrorDialog('Verification Failed: ${e.message}');
  //   }
  // }

  // void _showSuccessDialog() {
  //   showDialog(
  //     context: context,
  //     builder: (ctx) => AlertDialog(
  //       title: const Text('Success!'),
  //       content: const Text('You have successfully signed in.'),
  //       actions: <Widget>[
  //         TextButton(
  //           onPressed: () {
  //             Navigator.of(ctx).pop();
  //             Navigator.of(context).pop(); // Go back to the main screen
  //           },
  //           child: const Text('OK'),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // void _showErrorDialog(String message) {
  //   showDialog(
  //     context: context,
  //     builder: (ctx) => AlertDialog(
  //       title: const Text('Error'),
  //       content: Text(message),
  //       actions: <Widget>[
  //         TextButton(
  //           onPressed: () {
  //             Navigator.of(ctx).pop();
  //           },
  //           child: const Text('OK'),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(
          size: 30,
          color: const Color.fromARGB(255, 7, 77, 134),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        ),
        title: Text(
          "Verify ${widget.countryCode} ${widget.number}",
          style: GoogleFonts.chakraPetch(
            fontSize: 20,
            wordSpacing: 1,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 7, 77, 134),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.more_vert_rounded,
              size: 30,
              color: const Color.fromARGB(255, 7, 77, 134),
            ),
          ),
        ],
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.symmetric(horizontal: 35),
        child: Column(
          children: [
            SizedBox(height: 10),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'we have sent SMS with a code to ',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 17,
                      wordSpacing: 1,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: widget.countryCode + widget.number,
                    style: GoogleFonts.chakraPetch(
                      fontSize: 17,
                      wordSpacing: 1,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: ' wrong number?',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 17,
                      wordSpacing: 1,
                      fontWeight: FontWeight.w600,
                      color: const Color.fromARGB(255, 7, 77, 134),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            OTPTextField(
              length: 6,
              width: MediaQuery.of(context).size.width,
              fieldWidth: 30,
              style: TextStyle(fontSize: 17),
              textFieldAlignment: MainAxisAlignment.spaceAround,
              fieldStyle: FieldStyle.underline,
              onCompleted: (pin) {
                print("Completed: " + pin);
              },
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Enter 6-digit code',
                  style: GoogleFonts.chakraPetch(
                    fontSize: 15,
                    wordSpacing: 1,
                    fontWeight: FontWeight.w600,
                    color: const Color.fromARGB(255, 54, 53, 53),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text(
                    'Submit',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 20,
                      wordSpacing: 1,
                      fontWeight: FontWeight.w600,
                      color: const Color.fromARGB(255, 7, 77, 134),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 100),
            bottomButton('Resend SMS', Icons.message),
            SizedBox(height: 12),
            Divider(color: Colors.grey),
            SizedBox(height: 12),
            bottomButton('Call Me', Icons.call),
          ],
        ),
      ),
    );
  }

  Widget bottomButton(String text, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 15,
      children: [
        Icon(icon, size: 25, color: const Color.fromARGB(255, 7, 77, 134)),
        Text(
          text,
          style: GoogleFonts.chakraPetch(
            fontSize: 20,
            wordSpacing: 1,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 40, 74, 102),
          ),
        ),
      ],
    );
  }
}
