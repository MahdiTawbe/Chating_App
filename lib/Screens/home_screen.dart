import 'package:chatapp/Models/chat_model.dart';
import 'package:chatapp/NewScreen/call_screen.dart';
import 'package:chatapp/Pages/camera_page.dart';
import 'package:chatapp/Pages/chat_page.dart';
import 'package:chatapp/Pages/status_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.chatmodels,
    required this.sourcechat,
    required this.onImgSend,
  });
  final List<ChatModel> chatmodels;
  final ChatModel sourcechat;
  final Function onImgSend;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 7, 77, 134),
        title: Text(
          'ChatingApp',
          style: GoogleFonts.caudex(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search_rounded)),
          PopupMenuButton(
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(value: 'New Group', child: Text('New Group')),
                PopupMenuItem(
                  value: 'New Brodcast',
                  child: Text('New Brodcast'),
                ),
                PopupMenuItem(value: 'Chating Web', child: Text('Chating Web')),
                PopupMenuItem(
                  value: 'Start Message',
                  child: Text('Start Message'),
                ),
                PopupMenuItem(value: 'Settings', child: Text('Settings')),
              ];
            },
          ),
        ],
        bottom: TabBar(
          controller: _controller,
          dividerHeight: 0,
          padding: EdgeInsets.only(top: 10),
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: const Color.fromARGB(255, 135, 133, 133),
          labelStyle: GoogleFonts.caudex(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          tabs: [
            Tab(icon: Icon(Icons.camera_alt_rounded)),
            Tab(text: 'Chats'),
            Tab(text: 'Status'),
            Tab(text: 'Calls'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          CameraPage(onImgSend: widget.onImgSend),
          ChatPage(
            chatmodels: widget.chatmodels,
            sourcechat: widget.sourcechat,
          ),
          StatusPage(),
          CallScreen(),
        ],
      ),
    );
  }
}
