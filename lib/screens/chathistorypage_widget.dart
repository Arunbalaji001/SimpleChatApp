import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:simple_chat_app/bloc/chat_history_cubit/chat_history_cubit.dart';
import 'package:simple_chat_app/data/chat_message_model.dart';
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

  TextEditingController? userController;
  ScrollController? scrollController;


  @override
  void initState() {
    userController ??= TextEditingController();
    scrollController ??= ScrollController();
    if( context.read<ChatHistoryCubit>().state is! ChatHistoryLoaded) {
      context.read<ChatHistoryCubit>().getChatData();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double _screenHeight = MediaQuery.of(context).size.height;
    double _screenWidth = MediaQuery.of(context).size.width;
    String userName= widget.chatPartner.name;
    String nameInitial= userName[0];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(_screenWidth, context, nameInitial, userName),
      body: SafeArea(
        child: BlocBuilder<ChatHistoryCubit, ChatHistoryState>(
            builder: (context, historyState) {
              if(historyState is ChatHistoryLoaded){
                List<ChatMessage> chatMessages= historyState.props.first as List<ChatMessage>;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (scrollController!=null && scrollController!.hasClients) {
                    scrollController?.animateTo(
                      scrollController?.position.maxScrollExtent??0,
                      duration: Duration(milliseconds: 250),
                      curve: Curves.bounceOut
                    );
                  }
                  else{
                    print('AS :: Condition Failed');
                  }
                });
                return SizedBox(
                  width: _screenWidth,
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          padding:  EdgeInsets.symmetric(vertical: 16,horizontal: 18),
                          itemBuilder: (context, index) {
                            ChatMessage chatMessage = chatMessages[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 24),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: chatMessage.msgType==MsgType.received?
                                MainAxisAlignment.start: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if(chatMessage.msgType==MsgType.received)
                                  Container(
                                    height: 32,
                                    width: 32,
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
                                    child: widget.chatPartner.imageUrl!=null?Image.network(
                                     widget.chatPartner.imageUrl.toString(),
                                      height: 32,
                                      width: 32,
                                      fit: BoxFit.cover,
                                      frameBuilder: (context, child, frame, _) {
                                        if (frame == null) {
                                          return Container(
                                            alignment: Alignment.center,
                                            child: SizedBox(
                                              height: 18,
                                              width: 18,
                                              child: const Center(
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 1.5,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        return child;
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
                                  if(chatMessage.msgType==MsgType.received)
                                  const SizedBox(width: 12,),
                                  Column(
                                    crossAxisAlignment: (chatMessage.msgType==MsgType.received)?
                                    CrossAxisAlignment.start:
                                    CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular((chatMessage.msgType==MsgType.received)?12:0),
                                            topLeft: Radius.circular((chatMessage.msgType==MsgType.sent)?12:0),
                                            bottomLeft: Radius.circular(12),
                                            bottomRight: Radius.circular(12),
                                          ),
                                          color: Colors.grey.shade200
                                        ),
                                        child: Text(
                                          chatMessage.body.toString()
                                        ),
                                      ),
                                      const SizedBox(height: 4,),
                                      Text(
                                          chatMessage.time.toString(),
                                          style: Theme.of(context).textTheme.bodySmall?.apply(
                                            color: Colors.blueGrey
                                          ),
                                      ),
                                    ],
                                  ),
                                  if(chatMessage.msgType==MsgType.sent)
                                    const SizedBox(width: 12,),
                                  if(chatMessage.msgType==MsgType.sent)
                                    Container(
                                      height: 32,
                                      width: 32,
                                      clipBehavior: Clip.hardEdge,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.pink.shade600,
                                              Colors.blue.shade800,
                                            ],
                                            begin: Alignment.topRight,
                                            end: Alignment.bottomLeft,
                                          )
                                      ),
                                      child: Text(
                                        'A',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white
                                        ),
                                      ),
                                    ),

                                ],
                              ),
                            );
                          },
                          itemCount: chatMessages.length,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.shade100,
                          border: Border(
                            top: BorderSide(
                              color: Colors.blueGrey.shade100,
                              width: 1
                            )
                          )
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                  controller: userController,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    hintText: 'Type your message',
                                  )
                              ),
                            ),
                            const SizedBox(width: 8,),
                            InkWell(
                              onTap: () {
                                if(userController!=null && userController!.text.isNotEmpty){
                                  context.read<ChatHistoryCubit>().addMsg(msg: userController?.text??'');
                                  userController?.clear();

                                  Fluttertoast.showToast(
                                      msg: "Message Sent",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.green.shade600,
                                      textColor: Colors.white,
                                      fontSize: 16.0
                                  );
                                }
                                else{
                                  Fluttertoast.showToast(
                                      msg: "Unable to send msg, check input",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      fontSize: 16.0
                                  );
                                }
                              },
                              child: Container(
                                // margin: EdgeInsets.symmetric(horizontal: 56),
                                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.blueGrey,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                      color: Colors.white,
                                      width: 1
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Send',
                                      style: Theme.of(context).textTheme.bodyLarge?.apply(
                                          color: Colors.white,
                                          fontWeightDelta: 2
                                      ),
                                    ),
                                    const SizedBox(width: 8,),
                                    Icon(
                                      Icons.send,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                );
              }
              else if(historyState is ChatHistoryLoading|| historyState is ChatHistoryInitial){
                return Container(
                  alignment: Alignment.center,
                  child: SizedBox(
                    height: 24,
                    width: 24,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Colors.blueGrey,
                      ),
                    ),
                  ),
                );
              }
              else{
                return Container(
                  alignment: Alignment.center,
                  child: SizedBox(
                      height: 24,
                      width: 24,
                      child: Text(
                          'Unable to load messages, try again later'
                      )
                  ),
                );
              }
            },),
      ),
    );
  }

  PreferredSize _buildAppBar(double _screenWidth, BuildContext context, String nameInitial, String userName) {
    return PreferredSize(
      preferredSize: Size(_screenWidth, 96),
      child: SafeArea(
        bottom: false,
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
                blurRadius: 2,
                spreadRadius: 2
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
              const SizedBox(width: 12,),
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
                          frameBuilder: (context, child, frame, _) {
                            if (frame == null) {
                              return Container(
                                alignment: Alignment.center,
                                child: SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 1.5,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }
                            return child;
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName,
                    style: Theme.of(context).textTheme.bodyMedium?.apply(
                        fontSizeDelta: 3
                    ),
                  ),
                  const SizedBox(height: 4,),
                  Text(
                      widget.chatPartner.lastSeen,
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

  @override
  void dispose() {
    userController?.dispose();
    scrollController?.dispose();
    super.dispose();
  }
}
