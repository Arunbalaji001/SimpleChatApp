import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:simple_chat_app/data/chat_message_model.dart';


part 'chat_history_state.dart';

class ChatHistoryCubit extends Cubit<ChatHistoryState> {
  ChatHistoryCubit() : super(ChatHistoryInitial());

  static final http.Client client = http.Client();

  Future<void> getChatData() async{
    emit(ChatHistoryLoading());
    var url = Uri.https('dummyjson.com', '/comments',{'limit':'10'});
    var response = await http.get(url);
    Map<String,dynamic> responseData = jsonDecode(response.body);
    List<dynamic> usersRawList = responseData['comments'];
    List<ChatMessage> receivedMsgs = [];
    for (var element in usersRawList) {
      receivedMsgs.add(ChatMessage.fromJson(element, msgType: MsgType.received));
      }
    var url2 = Uri.https('dummyjson.com', '/comments',{'limit':'10', 'skip':'10'});
    var response2 = await http.get(url2);
    Map<String,dynamic> responseData2 = jsonDecode(response2.body);
    List<dynamic> usersRawList2 = responseData2['comments'];
    List<ChatMessage> sentMsgs = [];
    for (var element in usersRawList2) {
      sentMsgs.add(ChatMessage.fromJson(element, msgType: MsgType.sent));
    }
    List<ChatMessage> allMsgs = [];
    for(int i=0; i<receivedMsgs.length; i++){
      allMsgs.add(receivedMsgs[i]);
      allMsgs.add(sentMsgs[i]);
    }
    emit(ChatHistoryLoaded(msgs: allMsgs));
  }

  void addMsg({required String msg}){
    if(state is ChatHistoryLoaded){
      List<ChatMessage> msgs = state.props.first as List<ChatMessage>;
      msgs.add(ChatMessage(body: msg, msgType: MsgType.sent));
      List<ChatMessage> updatedMsgs= List.from(msgs);
      emit(ChatHistoryLoaded(msgs: updatedMsgs));
    }
    else{
      Fluttertoast.showToast(msg: 'Unknown error occured',gravity: ToastGravity.BOTTOM);
    }
  }

}
