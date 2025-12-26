
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeContentTabCubit extends Cubit<int>{

  HomeContentTabCubit():super(0);

  void changeIndex({required int index})=>emit(index);

}