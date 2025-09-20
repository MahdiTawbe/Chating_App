import 'package:chatapp/NewScreen/login_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              SizedBox(height: 50),
              Text(
                'Welcome To ChatingApp',
                style: GoogleFonts.chakraPetch(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 7, 77, 134),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height / 8),
              Image.asset(
                'assets/images/000.png',
                height: 340,
                width: 340,
                color: const Color.fromARGB(255, 7, 77, 134),
              ),
              SizedBox(height: MediaQuery.of(context).size.height / 7),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.chakraPetch(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(text: 'Agree and continue to accept the '),
                      TextSpan(
                        text: 'ChatingApp Terms of service and privacy policy',
                        style: GoogleFonts.chakraPetch(
                          color: const Color.fromARGB(255, 54, 134, 144),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child: Container(
                  height: 50,
                  width: MediaQuery.of(context).size.width - 110,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 7, 77, 134),
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 13,
                        offset: Offset(1, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'AGREE AND CONTINUE',
                      style: GoogleFonts.chakraPetch(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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
