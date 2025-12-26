class UserModel {
  final String name;
  final String lastSeen;
  final String? imageUrl;
  final String lastMessage;
  final int unreadCount;

  UserModel({
    required this.name,
    required this.lastSeen,
    this.imageUrl,
    this.lastMessage="",
    this.unreadCount=0,
  });
}