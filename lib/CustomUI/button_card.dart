import 'package:chatapp/Models/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ButtonCard extends StatelessWidget {
  const ButtonCard({
    super.key,
    this.contact,
    required this.name,
    required this.icon,
  });
  final ChatModel? contact;
  final String name;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 23,
        backgroundColor: const Color.fromARGB(255, 40, 147, 235),
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(
        name,
        style: GoogleFonts.caudex(fontWeight: FontWeight.bold, fontSize: 20),
      ),
    );
  }
}
