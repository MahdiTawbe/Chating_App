class ChatModel {
  String name;
  String icon;
  bool isgroup;
  String time;
  String currentMessage;
  String? status;
  bool? select = false;
  int id;
  ChatModel({
    required this.name,
    required this.icon,
    required this.isgroup,
    required this.time,
    required this.currentMessage,
    this.status,
    this.select = false,
    required this.id,
  });
}

List<ChatModel> chats = [
  ChatModel(
    id: 1,
    name: 'Apex',
    icon: 'person',
    isgroup: false,
    time: '5:00',
    currentMessage: 'Hello world!',
  ),
  ChatModel(
    id: 2,
    name: 'CS2',
    icon: 'groups',
    isgroup: false,
    time: '6:00',
    currentMessage: 'Hello all!',
  ),
  ChatModel(
    id: 3,
    name: 'Dota',
    icon: 'person',
    isgroup: false,
    time: '5:00',
    currentMessage: 'Hello world!',
  ),
  ChatModel(
    id: 4,
    name: 'Battlefield',
    icon: 'groups',
    isgroup: true,
    time: '6:00',
    currentMessage: 'Hello all!',
  ),
  ChatModel(
    id: 5,
    name: 'Flutter',
    icon: 'person',
    isgroup: false,
    time: '5:00',
    currentMessage: 'Hello world!',
  ),
  ChatModel(
    id: 6,
    name: 'Node Js',
    icon: 'groups',
    isgroup: true,
    time: '6:00',
    currentMessage: 'Hello all!',
  ),
];
