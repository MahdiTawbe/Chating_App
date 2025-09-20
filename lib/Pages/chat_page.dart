import 'package:chatapp/CustomUI/custom_card.dart';
import 'package:chatapp/Models/chat_model.dart';
import 'package:chatapp/Screens/select_contact.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({
    super.key,
    required this.chatmodels,
    required this.sourcechat,
  });
  final List<ChatModel> chatmodels;
  final ChatModel sourcechat;
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SelectContact()),
          );
        },
        backgroundColor: const Color.fromARGB(255, 7, 77, 134),
        child: Icon(Icons.chat_rounded, size: 30, color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: widget.chatmodels.length,
        itemBuilder: (context, index) {
          return CustomCard(
            chatModel: chats[index],
            sourcechat: widget.sourcechat,
          );
        },
      ),
    );
  }
}
