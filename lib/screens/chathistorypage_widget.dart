import 'package:flutter/material.dart';
import 'package:simple_chat_app/data/user_model.dart';

class ChathistorypageWidget extends StatefulWidget {
  const ChathistorypageWidget({
    super.key,
    required this.chatPartner
  });

  final UserModel chatPartner;

  @override
  State<ChathistorypageWidget> createState() => _ChathistorypageWidgetState();
}

class _ChathistorypageWidgetState extends State<ChathistorypageWidget> {
  @override
  Widget build(BuildContext context) {
    double _screenHeight = MediaQuery.of(context).size.height;
    double _screenWidth = MediaQuery.of(context).size.width;
    String userName= widget.chatPartner.name;
    String nameInitial= userName[0];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(_screenWidth, 96),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 2),
                blurRadius: 4,
                spreadRadius: 4
              )
            ]
          ),
          child: Row(
            children: [
              InkWell(
                onTap: ()=> Navigator.of(context).pop(),
                child: Container(
                  height: 48,
                  width: 48,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.arrow_back,
                  ),
                ),
              ),
              const SizedBox(width: 24,),
              SizedBox(
                height: 48,
                width: 48,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Container(
                        height: 48,
                        width: 48,
                        clipBehavior: Clip.hardEdge,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade800,
                                Colors.pink.shade600
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                        ),
                        child:widget.chatPartner.imageUrl!=null?Image.network(
                          widget.chatPartner.imageUrl.toString(),
                          height: 48,
                          width: 48,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return SizedBox(
                              height: 16,
                              width: 16,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 1.2,
                                ),
                              ),
                            );
                          },
                        ):Text(
                          nameInitial.toUpperCase(),
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white
                          ),
                        ),
                      ),
                    ),
                    widget.chatPartner.lastSeen=='Online'?
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        height: 18,
                        width: 18,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.white,
                                width: 2
                            ),
                            shape: BoxShape.circle,
                            color: Colors.green.shade300
                        ),
                      ),
                    ):SizedBox()
                  ],
                ),
              ),
              const SizedBox(width: 16,),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Name',
                    style: Theme.of(context).textTheme.bodyMedium?.apply(
                        fontSizeDelta: 3
                    ),
                  ),
                  const SizedBox(height: 4,),
                  Text(
                      'Online',
                      style: Theme.of(context).textTheme.bodyMedium?.apply(
                        color: Colors.blueGrey
                      )
                  )
                ],
              ),
            ],
          ),
        ),

      ),
    );
  }
}
