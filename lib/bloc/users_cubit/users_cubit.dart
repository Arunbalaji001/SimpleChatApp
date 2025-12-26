import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:simple_chat_app/data/user_model.dart';

import '../../data/data_repo.dart';

part 'users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit() : super(UsersInitial());

  void getData() {
    List<UserModel> users=generateUsers();
    users.sort((a, b) =>( a.name.toLowerCase()).compareTo(b.name.toLowerCase()),);
    Future.delayed(
        Duration.zero, () => emit(UsersDataLoaded(users: users)));

  }

    void addUser({required String name}){
      if(state is UsersDataLoaded){
        List<UserModel> oldUsersData= state.props.first as List<UserModel>;
        List<UserModel> newUserData= List.from(oldUsersData);
        newUserData.add(UserModel(name: name, lastSeen: 'Now'));
        emit(UsersDataLoaded(users: newUserData));
      }
      else{
        print('AS :: State Error');
      }
    }

  }

