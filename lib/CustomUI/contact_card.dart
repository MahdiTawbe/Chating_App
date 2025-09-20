import 'package:chatapp/Models/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact});
  final ChatModel contact;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        height: 53,
        width: 53,
        child: Stack(
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: const Color.fromARGB(255, 80, 108, 131),
              child: Icon(Icons.person_2_rounded, color: Colors.white),
            ),
            contact.select!
                ? Positioned(
                    bottom: 4,
                    right: 5,
                    child: CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 35, 144, 91),
                      radius: 10,
                      child: Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  )
                : Container(),
          ],
        ),
      ),
      title: Text(
        contact.name,
        style: GoogleFonts.caudex(fontWeight: FontWeight.bold, fontSize: 20),
      ),
      subtitle: Text(
        contact.status!,
        style: GoogleFonts.caudex(fontWeight: FontWeight.bold, fontSize: 15),
      ),
    );
  }
}
