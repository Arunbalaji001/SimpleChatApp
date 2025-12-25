import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(NavigationHome());

  void changePage({required int index}){
    switch (index) {
      case 0:
        if(state is! NavigationHome) {
          emit(NavigationHome());
        }
        break;
      case 1:
        if(state is! NavigationOffers) {
          emit(NavigationOffers());
        }
        break;
      case 2:
        if(state is! NavigationSettings) {
          emit(NavigationSettings());
        }
        break;
    }
  }

}

