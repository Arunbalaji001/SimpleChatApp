part of 'navigation_cubit.dart';

sealed class NavigationState extends Equatable {
  const NavigationState();

  int getStateIndex();
}

final class NavigationHome extends NavigationState {
  @override
  List<Object> get props => [];

  @override
  int getStateIndex() =>0;
}
final class NavigationOffers extends NavigationState {
  @override
  List<Object> get props => [];
  @override
  int getStateIndex() =>1;
}
final class NavigationSettings extends NavigationState {
  @override
  List<Object> get props => [];
  @override
  int getStateIndex() =>2;
}
