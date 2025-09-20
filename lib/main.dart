import 'package:camera/camera.dart';
import 'package:chatapp/NewScreen/landing_screen.dart';
import 'package:chatapp/Screens/camera_screen.dart';
import 'package:chatapp/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  cameras = await availableCameras();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 7, 77, 134),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: LandingScreen(),
    );
  }
}
