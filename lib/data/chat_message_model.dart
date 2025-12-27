import 'dart:math';

final random = Random();


  final options = [
    "Few Secs ago",
    "5 minutes ago",
    "10 minutes ago",
    "30 minutes ago",
    "1 hour ago",
    "2 hours ago",
    "Yesterday",
  ];

enum MsgType{sent, received}
class ChatMessage {
  int? id;
  String? body;
  String time = createRandomTime();
  MsgType msgType;

  ChatMessage({this.id, this.body,this.time='Few seconds ago', required this.msgType});

  ChatMessage.fromJson(Map<String, dynamic> json,{required this.msgType}) {
    id = json['id'];
    body = json['body'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['body'] = this.body;
    data['msgType'] = this.msgType;
    return data;
  }
}


String createRandomTime()=>options[random.nextInt(options.length)];