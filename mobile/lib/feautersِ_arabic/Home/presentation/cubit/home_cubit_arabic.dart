import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/Home/presentation/screens/SettingsScreen_arabic.dart';
import 'package:naba/feauters/Home/presentation/screens/ReelsScreen.dart';

import '../screens/HomePage_arabic.dart';

part 'home_state_arabic.dart';

class HomeCubitArabic extends Cubit<HomeStateArabic> {
  HomeCubitArabic() : super(HomeInitial());
  static HomeCubitArabic get(context) => BlocProvider.of(context);
  int selectedIndex = 2;
  Widget get currentScreen => screens[selectedIndex];
  List<Widget> screens = [
    SettingsscreenArabic(),
    Reelsscreen(),
    HomepageArabic()
  ];
  void onItemTapped(int index) {
    selectedIndex = index;
    emit(Navchange());
  }
}
