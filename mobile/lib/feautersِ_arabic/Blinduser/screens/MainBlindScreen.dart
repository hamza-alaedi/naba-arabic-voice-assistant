import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/Blinduser/cubit/blind_user_cubit.dart';
import 'package:naba/feauters%D9%90_arabic/Blinduser/screens/HomePage.dart';

import '../../../Constants.dart';

class MaibBlindScreen extends StatelessWidget {
  const MaibBlindScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BlindUserCubit, BlindUserState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = BlindUserCubit.get(context);
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              centerTitle: true,
              backgroundColor: AppColors.primary,
              title: Text(
                'Naba',
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            body: BlindHomePage(),

            // bottomNavigationBar: BottomNavigationBar(
            //   selectedItemColor: AppColors.primary,
            //   unselectedIconTheme: IconThemeData(
            //     color: Color(0xff5D5D5D),
            //   ),
            //   unselectedItemColor: Color(0xff5D5D5D),
            // currentIndex: cubit.selectedIndex,
            // onTap: (index) => cubit.onItemTapped(index),
            // items: const [
            //   BottomNavigationBarItem(
            //     icon: Icon(
            //       Icons.home,
            //     ),
            //     label: 'الصقحة الرئيسية',
          ),
          // ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.video_settings_outlined),
          //   label: 'الريلات',
          // ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.settings),
          //   label: 'الإعدادت',
          // ),
        );
      },
    );
  }
}
