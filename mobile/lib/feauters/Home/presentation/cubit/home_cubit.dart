import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters/Home/presentation/screens/ReelsScreen.dart';
import 'package:naba/feauters/Home/presentation/screens/SettingsScreen.dart';

import '../screens/HomePage.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  static HomeCubit get(context) => BlocProvider.of(context);
  int selectedIndex = 0;
  Widget get currentScreen => screens[selectedIndex];
  List<Widget> screens = [Homepage(), Reelsscreen(), Settingsscreen()];
  void onItemTapped(int index) {
    selectedIndex = index;
    emit(Navchange());
  }
}
