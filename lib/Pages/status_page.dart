import 'package:chatapp/CustomUI/StatusPage/head_own_status.dart';
import 'package:chatapp/CustomUI/StatusPage/others_status.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StatusPage extends StatefulWidget {
  const StatusPage({super.key});

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 20,
        children: [
          SizedBox(
            height: 48,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color.fromARGB(255, 199, 221, 232),
              elevation: 4,
              child: Icon(
                Icons.edit,
                color: const Color.fromARGB(255, 52, 100, 124),
              ),
            ),
          ),
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: const Color.fromARGB(255, 20, 74, 101),
            elevation: 5,
            child: Icon(
              Icons.camera_alt_rounded,
              color: const Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeadOwnStatus(),
            label("Recent Updates"),
            OthersStatus(
              name: "Apex",
              imageName: 'assets/images/5.jpg',
              time: "11:00",
              isSeen: false,
              statusNum: 1,
            ),
            OthersStatus(
              name: "Cs2",
              imageName: 'assets/images/2.jpg',
              time: "1:00",
              isSeen: false,
              statusNum: 3,
            ),
            OthersStatus(
              name: "Dota",
              imageName: 'assets/images/1.jpg',
              time: "5:00",
              isSeen: false,
              statusNum: 2,
            ),
            OthersStatus(
              name: "Flutter",
              imageName: 'assets/images/3.jpg',
              time: "2:00",
              isSeen: false,
              statusNum: 3,
            ),
            SizedBox(height: 10),
            label("Viewed Updates"),
            OthersStatus(
              name: "Dota",
              imageName: 'assets/images/1.jpg',
              time: "5:00",
              isSeen: false,
              statusNum: 1,
            ),
            OthersStatus(
              name: "Flutter",
              imageName: 'assets/images/3.jpg',
              time: "2:00",
              isSeen: false,
              statusNum: 10,
            ),
          ],
        ),
      ),
    );
  }

  Widget label(String labelName) {
    return Container(
      height: 43,
      width: MediaQuery.of(context).size.width,
      color: const Color.fromARGB(153, 158, 158, 158),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
        child: Text(
          labelName,
          style: GoogleFonts.caudex(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
