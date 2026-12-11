part of 'onboard_cubit.dart';

@immutable
abstract class OnboardState {}

class OnboardInitial extends OnboardState {}

class Checkboctoogle extends OnboardState {
  final bool isChecked;
  Checkboctoogle(this.isChecked);
}

class OnboardInvalid extends OnboardState {}

class OnboardStateUpdated extends OnboardState {}

class OnboardValid extends OnboardState {}
