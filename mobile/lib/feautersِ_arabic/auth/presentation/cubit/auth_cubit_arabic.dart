import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/core/params/params.dart';
import 'package:naba/feauters%D9%90_arabic/auth/data/datasource/LoginRemote.dart';
import 'package:naba/feauters%D9%90_arabic/auth/data/datasource/SignupRemote.dart';
import 'package:naba/feauters%D9%90_arabic/auth/data/repository_imp/LoginImp.dart';
import 'package:naba/feauters%D9%90_arabic/auth/domain/usecase/LoginUseCase.dart';
import 'package:naba/feauters%D9%90_arabic/auth/domain/usecase/SignupUseCase.dart';
import 'package:naba/feauters%D9%90_arabic/auth/presentation/screens/VolunteerLogin_arabic.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/connection/network_info.dart';
import '../../../../core/databases/api/dio_consumer.dart';
import '../../../Home/presentation/screens/VolunteerHomePage_arabic.dart';
import '../../data/repository_imp/SignupImp.dart';

part 'auth_state_arabic.dart';

class AuthCubitArabic extends Cubit<AuthStateArabic> {
  AuthCubitArabic() : super(AuthInitial());
  static AuthCubitArabic get(context) => BlocProvider.of(context);

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  void validateFields(BuildContext context) {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      emit(FillTextArabic());
    } else {
      eitherFailureOrSignup(firstNameController.text, lastNameController.text,
          emailController.text, passwordController.text, context);
    }
  }

  void loginValidate(BuildContext context) {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      emit(FillTextArabic());
    } else {
      eitherFailureOrLogin(
          emailController.text, passwordController.text, context);
    }
  }

  Future<void> eitherFailureOrSignup(String firstname, String lastname,
      String email, String password, BuildContext context) async {
    emit(SignUpLoading());
    try {
      final failureorsignup = await Signupusecase(
        repo: Signupimp(
          networkInfo: NetworkInfoImpl(DataConnectionChecker()),
          remoteData: Signupremote(api: DioConsumer(dio: Dio())),
        ),
      ).call(
          params: SignupParams(
              email: email,
              password: password,
              first_name: firstname,
              last_name: lastname));
      failureorsignup.fold(
        (failure) => emit(SignUpFailed(errMessage: failure.errMessage)),
        (user) async {
          // String modifiedToken = user.token.split('|')[1];
          // SharedPreferences prefs = await SharedPreferences.getInstance();
          // await prefs.setString('token', modifiedToken);
          // print(modifiedToken);
          emit(SignUpSuccessful());
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => VolunteerloginArabic()),
          );
        },
      );
    } catch (e) {
      emit(SignUpFailed(errMessage: 'An unexpected error occurred'));
    }
  }

  Future<void> eitherFailureOrLogin(
      String email, String password, BuildContext context) async {
    emit(LoginLoading());
    try {
      final loginResult = await Loginusecase(
        repo: Loginimp(
          networkInfo: NetworkInfoImpl(DataConnectionChecker()),
          remoteData: Loginremote(api: DioConsumer(dio: Dio())),
        ),
      ).call(
        params: LoginParams(
          email: email,
          password: password,
        ),
      );

      loginResult.fold(
        (failure) => emit(LoginFaield(errMessage: failure.errMessage)),
        (user) async {
          String accessToken = user['access'];
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('access', accessToken);
          print('Access Token: $accessToken');
          emit(LoginSuccessful());
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => VolunteerHomePageArabic()),
          );
        },
      );
    } catch (e) {
      emit(LoginFaield(errMessage: 'An unexpected error occurred'));
      print("Error: $e");
    }
  }
}
