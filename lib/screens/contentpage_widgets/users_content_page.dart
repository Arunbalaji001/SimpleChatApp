import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_chat_app/bloc/users_cubit/users_cubit.dart';
import 'package:simple_chat_app/data/user_model.dart';
import 'package:simple_chat_app/screens/chathistorypage_widget.dart';

class UsersContentPage extends StatefulWidget {
  const UsersContentPage({super.key});

  @override
  State<UsersContentPage> createState() => _UsersContentPageState();
}

class _UsersContentPageState extends State<UsersContentPage> with AutomaticKeepAliveClientMixin {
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
                    children: [
                      SizedBox(
                        height: 64,
                        width: 64,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Container(
                                height: 64,
                                width: 64,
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
                            ),
                            users[index].lastSeen=='Online'?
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
                          const SizedBox(height: 8,),
                          Text(
                            users[index].lastSeen,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.blueGrey,
                                fontWeight: FontWeight.w400,
                                fontSize: 14
                            ),
                          ),
                        ],
                      )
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
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}