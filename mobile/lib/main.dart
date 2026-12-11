import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/Blinduser/cubit/blind_user_cubit.dart';
import 'package:naba/feauters%D9%90_arabic/Home/presentation/cubit/home_cubit_arabic.dart';
import 'package:naba/feauters%D9%90_arabic/onboarding/cubit/onboard_cubit_arabic.dart';
import 'package:naba/feauters%D9%90_arabic/onboarding/screen/SplashScreen_arabic.dart';

import 'feautersِ_arabic/auth/presentation/cubit/auth_cubit_arabic.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  @override
  Widget build(
    BuildContext context,
  ) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnboardCubitArabic>(
            create: (context) => OnboardCubitArabic(navigatorKey)),
        BlocProvider<AuthCubitArabic>(create: (context) => AuthCubitArabic()),
        BlocProvider<HomeCubitArabic>(create: (context) => HomeCubitArabic()),
        BlocProvider<BlindUserCubit>(
            create: (context) => BlindUserCubit(navigatorKey)),
      ],
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Cairo'),
        locale: Locale('ar', 'AE'),
        navigatorKey: navigatorKey, // Set the global navigatorKey here
        home: SplashscreenArabic(),
      ),
    );
  }
}
