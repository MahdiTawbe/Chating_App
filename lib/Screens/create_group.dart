import 'package:chatapp/CustomUI/avatar_card.dart';
import 'package:chatapp/CustomUI/contact_card.dart';
import 'package:chatapp/Models/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});

  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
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
  List<ChatModel> groupmember = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Group',
              style: GoogleFonts.caudex(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Add participants',
              style: GoogleFonts.caudex(fontSize: 15, color: Colors.white),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 26)),
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            itemCount: contacts.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Container(height: groupmember.length > 0 ? 90 : 10);
              }
              return InkWell(
                onTap: () {
                  if (contacts[index - 1].select == false) {
                    setState(() {
                      contacts[index - 1].select = true;
                      groupmember.add(contacts[index]);
                    });
                  } else {
                    setState(() {
                      contacts[index - 1].select = false;
                      groupmember.remove(contacts[index]);
                    });
                  }
                },
                child: ContactCard(contact: contacts[index - 1]),
              );
            },
          ),
          groupmember.length > 0
              ? Column(
                  children: [
                    Container(
                      height: 75,
                      color: Colors.white,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: contacts.length,
                        itemBuilder: (context, index) {
                          if (contacts[index].select == true) {
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  groupmember.remove(contacts[index]);
                                  contacts[index].select = false;
                                });
                              },
                              child: AvatarCard(contact: contacts[index]),
                            );
                          } else {
                            return Container();
                          }
                        },
                      ),
                    ),
                    Divider(thickness: 2),
                  ],
                )
              : Container(),
        ],
      ),
    );
  }
}
