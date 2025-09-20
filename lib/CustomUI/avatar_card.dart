import 'package:chatapp/Models/chat_model.dart';
import 'package:flutter/material.dart';

class AvatarCard extends StatelessWidget {
  const AvatarCard({super.key, required this.contact});
  final ChatModel contact;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Column(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 23,
                backgroundColor: const Color.fromARGB(255, 80, 108, 131),
                child: Icon(Icons.person_2_rounded, color: Colors.white),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 117, 117, 117),
                  radius: 10,
                  child: Icon(Icons.clear, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          Text(
            contact.name,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
