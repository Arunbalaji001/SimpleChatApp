import 'dart:math';

import 'package:simple_chat_app/data/user_model.dart';

List<UserModel> generateUsers({int count = 100}) {
  final random = Random();

  final names = [
    "Arun", "Balaji", "Sathya", "Kathir", "Velan",
    "Vijay", "Ajith", "Surya", "Prakash", "Mani",
    "Rahul", "Anand", "Deepak", "Naveen", "Kiran",
    "Sathish", "Gokul", "Kathir Velan", "Hari", "Kamal"
  ];

  final lastSeenOptions = [
    "Online",
    "5 minutes ago",
    "10 minutes ago",
    "30 minutes ago",
    "1 hour ago",
    "2 hours ago",
    "Yesterday",
  ];
  final messages = [
    "Hey, are you free?",
    "Call me when you can",
    "Sent the files 👍",
    "Let’s meet tomorrow",
    "Okay",
    "Got it",
    "On my way",
    "Thanks!",
    "Will update you",
    "Can you check this?",
  ];






  return List.generate(count, (index) {
    final name = "${names[random.nextInt(names.length)]} ${index + 1}";

    final lastSeen = lastSeenOptions[random.nextInt(lastSeenOptions.length)];

    final imageUrl = random.nextBool()
        ? "https://picsum.photos/256/256?random=$index"
        : null;
    final unreadCount = random.nextInt(10) > 6 ? random.nextInt(9) + 1 : 0;

    final lastMessage = messages[random.nextInt(messages.length)];

    return UserModel(
      name: name,
      lastSeen: lastSeen,
      imageUrl: imageUrl,
      lastMessage: lastMessage,
      unreadCount: unreadCount
    );
  });
}