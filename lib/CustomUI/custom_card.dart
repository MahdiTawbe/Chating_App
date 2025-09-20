import 'package:chatapp/Models/chat_model.dart';
import 'package:chatapp/Pages/individual_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.chatModel,
    required this.sourcechat,
  });
  final ChatModel chatModel;
  final ChatModel sourcechat;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                IndividualPage(chatModel: chatModel, sourcechat: sourcechat),
          ),
        );
      },
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueGrey,
              radius: 30,
              child: Icon(
                chatModel.isgroup ? Icons.groups : Icons.person,
                color: Colors.white,
                size: 30,
              ),
            ),
            title: Text(
              chatModel.name,
              style: GoogleFonts.chakraPetch(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 25,
              ),
            ),
            subtitle: Row(
              spacing: 7,
              children: [
                Icon(Icons.done_all_rounded),
                Text(
                  chatModel.currentMessage,
                  style: GoogleFonts.chakraPetch(
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 73, 71, 71),
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            trailing: Text(
              chatModel.time,
              style: GoogleFonts.chakraPetch(
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 38, 38, 38),
                fontSize: 13,
              ),
            ),
          ),
          Divider(height: 5, thickness: 3),
        ],
      ),
    );
  }
}
