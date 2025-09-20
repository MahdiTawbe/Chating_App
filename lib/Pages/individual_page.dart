import 'package:chatapp/CustomUI/own_file_card.dart';
import 'package:chatapp/CustomUI/own_message_card.dart';
import 'package:chatapp/CustomUI/reply_card.dart';
// import 'package:chatapp/CustomUI/reply_file_card.dart';
import 'package:chatapp/Models/chat_model.dart';
import 'package:chatapp/Models/message_model.dart';
import 'package:chatapp/Pages/camera_page.dart';
import 'package:chatapp/Screens/camera_view.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart' as emoji_picker;
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:http/http.dart' as http;

class IndividualPage extends StatefulWidget {
  const IndividualPage({
    super.key,
    required this.chatModel,
    required this.sourcechat,
  });
  final ChatModel chatModel;
  final ChatModel sourcechat;
  @override
  State<IndividualPage> createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  bool show = false;
  FocusNode focusNode = FocusNode();
  io.Socket? socket;
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool sendButton = false;
  List<MessageModel> messages = [];
  ImagePicker picker = ImagePicker();
  late XFile file;

  @override
  void initState() {
    super.initState();
    connect();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        setState(() {
          show = false;
        });
      }
    });
  }

  void connect() {
    //!! write your IP Address
    socket = io.io("Your IP Address:Port", <String, dynamic>{
      "transports": ["websocket"],
      "autoConnect": false,
    });
    socket!.connect();
    socket!.emit("signin", widget.sourcechat.id);
    socket!.onConnect((data) {
      print('Connected');
      socket!.on("message", (msg) {
        print(msg);
        setMessage("destination", msg["message"], msg["path"]);
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      });
    });
    print(socket!.connected);
  }

  void sendMessage(String message, int sourceId, int targetId, String path) {
    setMessage("source", message, path);
    socket!.emit("message", {
      "message": message,
      "sourceId": sourceId,
      "targetId": targetId,
      "path": path,
    });
  }

  void setMessage(String type, String message, String path) {
    MessageModel messageModel = MessageModel(
      type: type,
      message: message,
      time: DateTime.now().toString().substring(10, 16),
      path: path,
    );
    setState(() {
      messages.add(messageModel);
    });
  }

  void onImgSend(String path) async {
    print("Succeed $path");
    var request = http.MultipartRequest(
      "POST",
      Uri.parse("Your IP Address:Port/routes/addimage"),
    );
    request.files.add(await http.MultipartFile.fromPath("img", path));
    request.headers.addAll({"Content-type": "multipart/form-data"});
    http.StreamedResponse response = await request.send();
    print(response);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          'assets/chatBackground/bg.jpg',
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
          color: const Color.fromARGB(120, 0, 0, 0),
          colorBlendMode: BlendMode.darken,
        ),
        Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            leadingWidth: 80,
            leading: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back, color: Colors.white),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.blueGrey,
                    child: Icon(
                      widget.chatModel.isgroup ? Icons.groups : Icons.person,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
            title: InkWell(
              onTap: () {},
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chatModel.name,
                    style: GoogleFonts.chakraPetch(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    'Last seen today at 12:00',
                    style: GoogleFonts.chakraPetch(
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 170, 168, 168),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.videocam, size: 23, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.call, size: 23, color: Colors.white),
              ),
              PopupMenuButton(
                color: Colors.white,
                iconColor: Colors.white,
                iconSize: 23,
                onSelected: (value) {},
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem(
                      value: 'View Contact',
                      child: Text('View Contact'),
                    ),
                    PopupMenuItem(
                      value: 'Media, links, and docs',
                      child: Text('Media links, and docs'),
                    ),
                    PopupMenuItem(
                      value: 'Chating Web',
                      child: Text('Chating Web'),
                    ),
                    PopupMenuItem(value: 'Search', child: Text('Search')),
                    PopupMenuItem(
                      value: 'Mute Notification',
                      child: Text('Mute Notification'),
                    ),
                    PopupMenuItem(value: 'Wallpaper', child: Text('Wallpaper')),
                  ];
                },
              ),
            ],
          ),
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: WillPopScope(
                onWillPop: () {
                  if (show) {
                    setState(() {
                      show = false;
                    });
                  } else {
                    Navigator.pop(context);
                  }
                  return Future.value(false);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        shrinkWrap: true,
                        itemCount: messages.length + 1,
                        itemBuilder: (context, index) {
                          if (index == messages.length) {
                            return SizedBox(height: 70);
                          }
                          if (messages[index].type == "source") {
                            if (messages[index].path == "") {
                              return OwnFileCard(path: messages[index].path);
                            } else {
                              return OwnMessageCard(
                                message: messages[index].message,
                                time: messages[index].time,
                              );
                            }
                          } else {
                            return ReplyCard(
                              message: messages[index].message,
                              time: messages[index].time,
                            );
                          }
                        },
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 6),
                                width: MediaQuery.of(context).size.width - 60,
                                child: Card(
                                  margin: EdgeInsets.only(
                                    left: 2,
                                    right: 2,
                                    bottom: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: TextFormField(
                                    onChanged: (value) {
                                      setState(() {
                                        sendButton = value.isNotEmpty;
                                      });
                                    },
                                    controller: _controller,
                                    focusNode: focusNode,
                                    textAlignVertical: TextAlignVertical.center,
                                    keyboardType: TextInputType.multiline,
                                    maxLines: 5,
                                    minLines: 1,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: 'Type a message',
                                      prefixIcon: IconButton(
                                        onPressed: () {
                                          focusNode.unfocus();
                                          setState(() {
                                            show = !show;
                                          });
                                        },
                                        icon: Icon(
                                          Icons.emoji_emotions_outlined,
                                          color: Color.fromARGB(
                                            255,
                                            7,
                                            77,
                                            134,
                                          ),
                                        ),
                                      ),
                                      suffixIcon: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            onPressed: () {
                                              showModalBottomSheet(
                                                backgroundColor:
                                                    Colors.transparent,
                                                context: context,
                                                builder: (builder) =>
                                                    bottomSheet(),
                                              );
                                            },
                                            icon: Icon(
                                              Icons.attach_file_rounded,
                                              color: Color.fromARGB(
                                                255,
                                                7,
                                                77,
                                                134,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      CameraPage(
                                                        onImgSend: onImgSend,
                                                      ),
                                                ),
                                              );
                                            },
                                            icon: Icon(
                                              Icons.camera_alt_outlined,
                                              color: Color.fromARGB(
                                                255,
                                                7,
                                                77,
                                                134,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      contentPadding: EdgeInsets.all(10),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: CircleAvatar(
                                  backgroundColor: Color.fromARGB(
                                    255,
                                    7,
                                    77,
                                    134,
                                  ),
                                  radius: 25,
                                  child: IconButton(
                                    onPressed: () {
                                      if (sendButton) {
                                        _scrollController.animateTo(
                                          _scrollController
                                              .position
                                              .maxScrollExtent,
                                          duration: Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                        );
                                        sendMessage(
                                          _controller.text,
                                          widget.sourcechat.id,
                                          widget.chatModel.id,
                                          "",
                                        );
                                        _controller.clear();
                                        setState(() {
                                          sendButton = false;
                                        });
                                      }
                                    },
                                    icon: Icon(
                                      sendButton ? Icons.send : Icons.mic,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Offstage(
                            offstage: !show,
                            child: SizedBox(height: 250, child: emojiSelect()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget iconCreation(IconData icon, Color color, String text, onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, size: 29, color: Colors.white),
          ),
          SizedBox(height: 7),
          Text(
            text,
            style: GoogleFonts.chakraPetch(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget bottomSheet() {
    return SizedBox(
      height: 278,
      width: MediaQuery.of(context).size.width,
      child: Card(
        margin: EdgeInsets.all(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            spacing: 23,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                spacing: 35,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconCreation(
                    Icons.insert_drive_file,
                    Colors.indigo,
                    'Documents',
                    () {},
                  ),
                  iconCreation(Icons.camera_alt, Colors.pink, 'Camera', () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CameraPage(onImgSend: onImgSend),
                      ),
                    );
                  }),
                  iconCreation(
                    Icons.insert_photo_rounded,
                    Colors.purple,
                    'Gallery',
                    () async {
                      final pickedFile = await picker.pickImage(
                        source: ImageSource.gallery,
                      );

                      if (pickedFile != null) {
                        setState(() {
                          file = pickedFile;
                        });
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CameraView(
                              path: pickedFile.path,
                              onImgSend: onImgSend,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
              Row(
                spacing: 40,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconCreation(Icons.headset, Colors.orange, 'Audio', () {}),
                  iconCreation(
                    Icons.location_pin,
                    Colors.green,
                    'Location',
                    () {},
                  ),
                  iconCreation(
                    Icons.contact_phone_rounded,
                    Colors.blue,
                    'Contact',
                    () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget emojiSelect() {
    return emoji_picker.EmojiPicker(
      onEmojiSelected: (category, emoji) {
        setState(() {
          _controller.text = _controller.text + emoji.emoji;
        });
      },
      onBackspacePressed: () {
        setState(() {
          _controller
            ..text = _controller.text.characters.skipLast(1).toString()
            ..selection = TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length),
            );
        });
      },
      config: emoji_picker.Config(
        height: 256,
        checkPlatformCompatibility: true,
        emojiViewConfig: emoji_picker.EmojiViewConfig(
          columns: 7,
          emojiSizeMax:
              32 *
              (foundation.defaultTargetPlatform == TargetPlatform.iOS
                  ? 1.30
                  : 1.0),
        ),
      ),
    );
  }
}
