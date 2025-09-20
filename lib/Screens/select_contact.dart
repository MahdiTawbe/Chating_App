import 'package:chatapp/CustomUI/button_card.dart';
import 'package:chatapp/CustomUI/contact_card.dart';
import 'package:chatapp/Models/chat_model.dart';
import 'package:chatapp/Screens/create_group.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectContact extends StatefulWidget {
  const SelectContact({super.key});

  @override
  State<SelectContact> createState() => _SelectContactState();
}

class _SelectContactState extends State<SelectContact> {
  @override
  Widget build(BuildContext context) {
    List<ChatModel> contacts = [
      ChatModel(
        id: 1,
        name: 'flutter',
        icon: '',
        isgroup: false,
        time: '',
        currentMessage: '',
        status: 'developer',
      ),
      ChatModel(
        id: 2,
        name: 'Mmmm',
        icon: '',
        isgroup: false,
        time: '',
        currentMessage: '',
        status: 'busy',
      ),
      ChatModel(
        id: 3,
        name: 'wwwww',
        icon: '',
        isgroup: false,
        time: '',
        currentMessage: '',
        status: 'ttttt',
      ),
      ChatModel(
        id: 4,
        name: 'flutter',
        icon: '',
        isgroup: false,
        time: '',
        currentMessage: '',
        status: 'developer',
      ),
      ChatModel(
        id: 5,
        name: 'Mmmm',
        icon: '',
        isgroup: false,
        time: '',
        currentMessage: '',
        status: 'busy',
      ),
      ChatModel(
        id: 6,
        name: 'wwwww',
        icon: '',
        isgroup: false,
        time: '',
        currentMessage: '',
        status: 'ttttt',
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Contact',
              style: GoogleFonts.caudex(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              '256 Contacts',
              style: GoogleFonts.caudex(fontSize: 15, color: Colors.white),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 26)),
          PopupMenuButton(
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  value: 'Invite a friend',
                  child: Text('Invite a friend'),
                ),
                PopupMenuItem(value: 'Contacts', child: Text('Contacts')),
                PopupMenuItem(value: 'Refresh', child: Text('Refresh')),
                PopupMenuItem(value: 'Help', child: Text('Help')),
              ];
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CreateGroup()),
                );
              },
              child: ButtonCard(name: 'New Group', icon: Icons.group),
            );
          } else if (index == 1) {
            return ButtonCard(name: 'Add Contact', icon: Icons.person_add);
          }
          return ContactCard(contact: contacts[index - 2]);
        },
      ),
    );
  }
}
