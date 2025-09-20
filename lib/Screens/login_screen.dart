import 'package:chatapp/CustomUI/button_card.dart';
import 'package:chatapp/Models/chat_model.dart';
import 'package:chatapp/Screens/home_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  ChatModel? sourceChat;

  List<ChatModel> chatmodels = [
    ChatModel(
      name: 'Apex',
      icon: 'person',
      isgroup: false,
      time: '5:00',
      currentMessage: 'Hello world!',
      id: 1,
    ),
    // ChatModel(
    //   name: 'CS2',
    //   icon: 'groups',
    //   isgroup: true,
    //   time: '6:00',
    //   currentMessage: 'Hello all!',
    // ),
    ChatModel(
      name: 'Dota',
      icon: 'person',
      isgroup: false,
      time: '5:00',
      currentMessage: 'Hello world!',
      id: 2,
    ),

    ChatModel(
      name: 'Flutter',
      icon: 'person',
      isgroup: false,
      time: '5:00',
      currentMessage: 'Hello world!',
      id: 3,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: chatmodels.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              sourceChat = chatmodels.removeAt(index);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(
                    onImgSend: () {},
                    chatmodels: chatmodels,
                    sourcechat: sourceChat!,
                  ),
                ),
              );
            },
            child: ButtonCard(name: chatmodels[index].name, icon: Icons.person),
          );
        },
      ),
    );
  }
}
