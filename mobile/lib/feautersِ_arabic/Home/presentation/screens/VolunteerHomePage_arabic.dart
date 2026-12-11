import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Constants.dart';
import '../cubit/home_cubit_arabic.dart';

class VolunteerHomePageArabic extends StatelessWidget {
  const VolunteerHomePageArabic({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubitArabic, HomeStateArabic>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = HomeCubitArabic.get(context);
        return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              centerTitle: true,
              backgroundColor: AppColors.primary,
              title: const Text(
                'Logo',
                style: TextStyle(
                  color: AppColors.white,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            body: cubit.currentScreen,
            bottomNavigationBar: BottomNavigationBar(
              selectedItemColor: AppColors.primary,
              unselectedIconTheme: IconThemeData(
                color: Color(0xff5D5D5D),
              ),
              unselectedItemColor: Color(0xff5D5D5D),
              currentIndex: cubit.selectedIndex,
              onTap: (index) => cubit.onItemTapped(index),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(
                    Icons.settings,
                  ),
                  label: 'الإعدادت',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.video_settings_outlined),
                  label: 'الريلات',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'الصفحة الرئيسية',
                ),
              ],
            ));
      },
    );
  }
}
