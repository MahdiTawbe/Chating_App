import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeadOwnStatus extends StatelessWidget {
  const HeadOwnStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: Colors.white,
            backgroundImage: AssetImage("assets/images/4.jpg"),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: CircleAvatar(
              radius: 10,
              backgroundColor: const Color.fromARGB(255, 20, 74, 101),
              child: Icon(Icons.add, color: Colors.white, size: 15),
            ),
          ),
        ],
      ),
      title: Text(
        'My Status',
        style: GoogleFonts.caudex(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      subtitle: Text(
        'Tap to add status update',
        style: GoogleFonts.caudex(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 74, 74, 74),
        ),
      ),
    );
  }
}
