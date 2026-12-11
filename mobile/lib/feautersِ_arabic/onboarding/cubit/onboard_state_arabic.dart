part of 'onboard_cubit_arabic.dart';

@immutable
abstract class OnboardStateArabic {}

class OnboardInitial extends OnboardStateArabic {}

class Checkboctoogle extends OnboardStateArabic {
  final bool isChecked;
  Checkboctoogle(this.isChecked);
}

class OnboardInvalid extends OnboardStateArabic {}

class OnboardValid extends OnboardStateArabic {}

class OnboardStateUpdated extends OnboardStateArabic {}

class SpeechReady extends OnboardStateArabic {}

class SpeechNotAvailable extends OnboardStateArabic {}

class SpeechListening extends OnboardStateArabic {}

class SpeechStopped extends OnboardStateArabic {}

class SpeechRespeak extends OnboardStateArabic {}

class Speech2Respeak extends OnboardStateArabic {}

class SpeechUpdated extends OnboardStateArabic {
  final String recognizedWords;

  SpeechUpdated(this.recognizedWords);
}
