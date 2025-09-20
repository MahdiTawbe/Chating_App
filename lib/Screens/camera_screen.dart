import 'dart:math';

import 'package:camera/camera.dart';
import 'package:chatapp/Screens/camera_view.dart';
import 'package:chatapp/Screens/video_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

late List<CameraDescription> cameras;

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key, required this.onImgSend});
  final Function onImgSend;
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _cameraController;
  late Future<void> cameraValue;
  bool isRecording = false;
  String videoPath = "";
  bool flash = false;
  bool iscameraFront = true;
  double transform = 0;
  @override
  void initState() {
    super.initState();
    _cameraController = CameraController(cameras[0], ResolutionPreset.high);
    cameraValue = _cameraController.initialize();
  }

  @override
  void dispose() {
    super.dispose();
    _cameraController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          FutureBuilder(
            future: cameraValue,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return CameraPreview(_cameraController);
              } else {
                return Center(child: CircularProgressIndicator());
              }
            },
          ),
          Positioned(
            bottom: 0,
            child: Container(
              color: Colors.black,
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            flash = !flash;
                          });
                          flash
                              ? _cameraController.setFlashMode(FlashMode.torch)
                              : _cameraController.setFlashMode(FlashMode.off);
                        },
                        icon: flash
                            ? Icon(
                                Icons.flash_on,
                                size: 28,
                                color: Colors.white,
                              )
                            : Icon(
                                Icons.flash_off,
                                size: 28,
                                color: Colors.white,
                              ),
                      ),

                      GestureDetector(
                        onLongPress: () async {
                          await _cameraController.startVideoRecording();
                        },
                        onLongPressUp: () async {
                          XFile videoPath = await _cameraController
                              .stopVideoRecording();
                          setState(() {
                            isRecording = false;
                          });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  VideoView(path: videoPath.path),
                            ),
                          );
                        },
                        onTap: () {
                          if (!isRecording) {}
                          takePhoto(context);
                        },
                        child: isRecording
                            ? Icon(
                                Icons.radio_button_on,
                                color: Colors.red,
                                size: 70,
                              )
                            : Icon(
                                Icons.panorama_fish_eye,
                                size: 70,
                                color: Colors.white,
                              ),
                      ),

                      IconButton(
                        onPressed: () async {
                          setState(() {
                            iscameraFront = !iscameraFront;
                            transform = transform + pi;
                          });
                          int cameraPos = iscameraFront ? 0 : 1;
                          _cameraController = CameraController(
                            cameras[cameraPos],
                            ResolutionPreset.high,
                          );
                          cameraValue = _cameraController.initialize();
                        },
                        icon: Transform.rotate(
                          angle: transform,
                          child: Icon(
                            Icons.flip_camera_android_outlined,
                            size: 28,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Hold for video, tap for photo',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.chakraPetch(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void takePhoto(BuildContext context) async {
    final XFile path = await _cameraController.takePicture();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CameraView(onImgSend: widget.onImgSend, path: path.path),
      ),
    );
  }
}
