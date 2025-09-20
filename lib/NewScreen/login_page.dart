import 'package:chatapp/Models/country_model.dart';
import 'package:chatapp/NewScreen/country_page.dart';
import 'package:chatapp/NewScreen/otp_screen.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String countryName = 'Lebanon';
  String countryCode = '+961';
  final TextEditingController _controller = TextEditingController();

  //! Comented this code because firebase phone number auth in my region dont work

  // final FirebaseAuth _auth = FirebaseAuth.instance;
  // bool isLoading = false;
  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  // void verifyPhoneNumber(BuildContext context) async {
  //   setState(() {
  //     isLoading = true;
  //   });

  //   final phoneNumber = '$countryCode${_controller.text.trim()}';

  //   await _auth.verifyPhoneNumber(
  //     phoneNumber: phoneNumber,
  //     verificationCompleted: (PhoneAuthCredential credential) async {
  //       await _auth.signInWithCredential(credential);
  //       setState(() {
  //         isLoading = false;
  //       });
  //       _showSuccessDialog();
  //     },
  //     verificationFailed: (FirebaseAuthException e) {
  //       setState(() {
  //         isLoading = false;
  //       });
  //       _showErrorDialog('Verification Failed: ${e.message}');
  //     },
  //     codeSent: (String verificationId, int? resendToken) {
  //       setState(() {
  //         isLoading = false;
  //       });
  //       Navigator.of(context).push(
  //         MaterialPageRoute(
  //           builder: (ctx) => OtpScreen(
  //             verificationId: verificationId,
  //             number: _controller.text.trim(),
  //             countryCode: countryCode,
  //           ),
  //         ),
  //       );
  //     },
  //     codeAutoRetrievalTimeout: (String verificationId) {
  //       // Handle timeout
  //       setState(() {
  //         isLoading = false;
  //       });
  //     },
  //   );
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
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Text(
          "Enter your phone number",
          style: GoogleFonts.chakraPetch(
            fontSize: 25,
            wordSpacing: 1,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 7, 77, 134),
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Text(
              "ChatinApp will send an sms message to verify your number.",
              textAlign: TextAlign.center,
              style: GoogleFonts.chakraPetch(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "What's my number?",
              style: GoogleFonts.chakraPetch(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 7, 77, 134),
              ),
            ),
            SizedBox(height: 5),
            countryCard(),
            SizedBox(height: 5),
            number(),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: ElevatedButton(
                onPressed: () {
                  if (_controller.text.length < 8) {
                    showMyDialog2();
                  } else {
                    showMyDialog1();
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 7, horizontal: 20),
                  backgroundColor: const Color.fromARGB(255, 7, 77, 134),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
                child: Text(
                  'Next',
                  style: GoogleFonts.chakraPetch(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget countryCard() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CountryPage(setCountryData: setCountryData),
          ),
        );
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 1.5,
        padding: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: const Color.fromARGB(255, 7, 77, 134),
              width: 1.8,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                child: Center(
                  child: Text(
                    countryName,
                    style: GoogleFonts.chakraPetch(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Icon(
              Icons.arrow_drop_down,
              color: const Color.fromARGB(255, 7, 77, 134),
              size: 28,
            ),
          ],
        ),
      ),
    );
  }

  Widget number() {
    return Container(
      width: MediaQuery.of(context).size.width / 1.5,
      height: 38,
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 70,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: const Color.fromARGB(255, 7, 77, 134),
                  width: 1.8,
                ),
              ),
            ),
            child: Row(
              children: [
                Text(
                  '+',
                  style: GoogleFonts.chakraPetch(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  countryCode.substring(1),
                  style: GoogleFonts.chakraPetch(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 30),
          Container(
            width: MediaQuery.of(context).size.width / 1.5 - 100,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: const Color.fromARGB(255, 7, 77, 134),
                  width: 1.8,
                ),
              ),
            ),
            child: TextFormField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(8),
                hintText: 'Phone Number',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void setCountryData(CountryModel countryModel) {
    setState(() {
      countryName = countryModel.name;
      countryCode = countryModel.code;
    });
    Navigator.pop(context);
  }

  Future<void> showMyDialog1() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Verifying your phone number',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Text(
                  '$countryCode  ${_controller.text}',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Text(
                  'would you like to edit the number?',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Edit',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OtpScreen(
                      // verificationId: verificationId,
                      number: _controller.text.trim(),
                      countryCode: countryCode,
                    ),
                  ),
                );
              },
              child: Text(
                'Ok',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 7, 77, 134),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> showMyDialog2() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'There is no number enter a number.',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Ok',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 7, 77, 134),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
