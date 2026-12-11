part of 'auth_cubit_arabic.dart';

@immutable
abstract class AuthStateArabic {}

class AuthInitial extends AuthStateArabic {}

class FillTextArabic extends AuthStateArabic {}

class SignUpLoading extends AuthStateArabic {}

class LoginLoading extends AuthStateArabic {}

class LoginFaield extends AuthStateArabic {
  final String errMessage;
  LoginFaield({required this.errMessage});
}

class SignUpFailed extends AuthStateArabic {
  final String errMessage;
  SignUpFailed({required this.errMessage});
}

class SignUpSuccessful extends AuthStateArabic {}

class LoginSuccessful extends AuthStateArabic {}
