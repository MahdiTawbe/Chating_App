import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          callCard("Dota 2", Icons.call_made, Colors.green, 'sep 20, 10:00'),
          callCard("Apex", Icons.call_missed, Colors.red, 'sep 19, 2:00'),
          callCard("Apex", Icons.call_missed, Colors.red, 'sep 19, 1:00'),
          callCard("CS 2", Icons.call_made, Colors.green, 'sep 16, 7:00'),
          callCard("Dota 2", Icons.call_made, Colors.green, 'sep 20, 10:00'),
          callCard("Apex", Icons.call_missed, Colors.red, 'sep 19, 2:00'),
          callCard("Apex", Icons.call_missed, Colors.red, 'sep 19, 1:00'),
          callCard("CS 2", Icons.call_made, Colors.green, 'sep 16, 7:00'),
          callCard("Dota 2", Icons.call_made, Colors.green, 'sep 20, 10:00'),
          callCard("Apex", Icons.call_missed, Colors.red, 'sep 19, 2:00'),
          callCard("Apex", Icons.call_missed, Colors.red, 'sep 19, 1:00'),
          callCard("CS 2", Icons.call_made, Colors.green, 'sep 16, 7:00'),
        ],
      ),
    );
  }

  Widget callCard(String name, IconData icon, Color iconColor, String time) {
    return Card(
      margin: EdgeInsets.only(bottom: 0.5),
      child: ListTile(
        leading: CircleAvatar(radius: 25),
        title: Text(
          name,
          style: GoogleFonts.chakraPetch(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 25,
          ),
        ),
        subtitle: Row(
          spacing: 15,
          children: [
            Icon(icon, color: iconColor),
            Text(time),
          ],
        ),
        trailing: Icon(Icons.call, size: 26, color: Colors.teal),
      ),
    );
  }
}
