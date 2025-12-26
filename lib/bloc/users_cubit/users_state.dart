part of 'users_cubit.dart';

sealed class UsersState extends Equatable {
  const UsersState();
}

final class UsersInitial extends UsersState {
  @override
  List<Object> get props => [];
}
final class UsersDataLoaded extends UsersState {
  const UsersDataLoaded({required this.users});
  final List<UserModel> users;

  @override
  bool operator ==(Object other) {
    return other.hashCode==hashCode;
  }

  @override
  List<Object> get props => [users];

  @override
  int get hashCode => identityHashCode(users);

}



final class UsersDataError extends UsersState {
  @override
  List<Object> get props => [];
}