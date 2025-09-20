import 'package:chatapp/Screens/camera_screen.dart';
import 'package:flutter/material.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key, required this.onImgSend});
  final Function onImgSend;
  @override
  Widget build(BuildContext context) {
    return CameraScreen(onImgSend: onImgSend);
  }
}
