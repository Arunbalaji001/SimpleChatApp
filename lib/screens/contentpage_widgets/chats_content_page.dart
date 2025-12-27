import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_chat_app/bloc/users_cubit/users_cubit.dart';
import 'package:simple_chat_app/data/user_model.dart';

import '../chathistorypage_widget.dart';

class ChatsContentPage extends StatefulWidget {
  const ChatsContentPage({super.key});

  @override
  State<ChatsContentPage> createState() => _ChatsContentPageState();
}

class _ChatsContentPageState extends State<ChatsContentPage> with AutomaticKeepAliveClientMixin{
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UsersCubit, UsersState>(
      builder: (context, usersDataState) {
        if(usersDataState is UsersDataLoaded){
          List<UserModel> users= usersDataState.props.first as List<UserModel>;
          return ListView.builder(
            itemBuilder: (context, index) {
              String userName= users[index].name;
              String nameInitial= userName[0];
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => ChathistorypageWidget(chatPartner: users[index],),));
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 64,
                            width: 64,
                            clipBehavior: Clip.hardEdge,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.green.shade400
                            ),
                            child: users[index].imageUrl!=null?Image.network(
                              users[index].imageUrl.toString(),
                              height: 64,
                              width: 64,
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
                          const SizedBox(width: 18,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                users[index].name,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16
                                ),
                              ),
                              const SizedBox(height: 4,),
                              Text(
                                users[index].lastMessage,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.blueGrey,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                
                        children: [
                          Text(
                            users[index].lastSeen,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.blueGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: 14
                            ),
                          ),
                          if( users[index].unreadCount>=1)...[
                          const SizedBox(height: 6,),
                          Container(
                            padding: EdgeInsets.all(6),
                            clipBehavior: Clip.hardEdge,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                              color: Colors.lightBlue.shade800
                            ),
                
                            child: Text(
                              users[index].unreadCount.toString(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12
                              ),
                            ),
                          ),
                                   ]
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
            itemCount: users.length,
          );
        }
        else if(usersDataState is UsersInitial){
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
                    'Unable to load Data, try again later'
                )
            ),
          );
        }
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
