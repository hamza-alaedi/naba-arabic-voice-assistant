import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/Home/presentation/screens/HomePage_arabic.dart';

import '../../../Home/presentation/screens/VolunteerHomePage.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  static AuthCubit get(context) => BlocProvider.of(context);

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  void validateFields(BuildContext context) {
    if (firstNameController.text.isEmpty &&
        lastNameController.text.isEmpty &&
        emailController.text.isEmpty &&
        passwordController.text.isEmpty) {
      emit(FillText());
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HomepageArabic()),
      );
    }
  }

  void loginValidate(BuildContext context) {
    if (emailController.text.isEmpty && passwordController.text.isEmpty) {
      emit(FillText());
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const VolunteerHomePage()),
      );
    }
  }
}
