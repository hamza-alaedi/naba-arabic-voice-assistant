import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:naba/feauters%D9%90_arabic/Blinduser/screens/MainBlindScreen.dart';
import 'package:naba/feauters%D9%90_arabic/onboarding/screen/WelcomeScreen_arabic.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../screen/ChooseUser_arabic.dart';

part 'onboard_state_arabic.dart';

class OnboardCubitArabic extends Cubit<OnboardStateArabic> {
  final GlobalKey<NavigatorState> navigatorKey;
  OnboardCubitArabic(this.navigatorKey) : super(OnboardInitial());

  static OnboardCubitArabic get(context) => BlocProvider.of(context);

  bool isListening = false;
  int currentIndex = 0; // Index for TTS text
  int currentScreenIndex = 0; // Index for navigation
  bool isSpeakingCompleted = false;
  final FlutterTts flutterTts = FlutterTts();
  bool speechEnabled = false;
  String _lastWords = '';
  SpeechToText speechToText = SpeechToText();

  /// List of screens for navigation
  final List<Widget> screens = [
    WelcomeScreenArabic(),
    ChooseUserArabic(),
  ];

  /// Handles double-tap to start or stop speech
  void speakDoubleTap(List<String> text) {
    if (speechToText.isNotListening) {
      flutterTts.stop();
      startListening(text);
    } else {
      stopListening();
    }
  }

  /// Speaks the current text item
  Future<void> speak(List<String> text) async {
    if (currentIndex < text.length && !isSpeakingCompleted) {
      await flutterTts.setLanguage("ar");
      await flutterTts.setPitch(1);
      await flutterTts.speak(text[currentIndex]);
    } else {
      print("Finished speaking all text items.");
    }
  }

  /// Speaks the next text item
  void speakNext(List<String> text) {
    if (currentIndex < text.length - 1) {
      currentIndex++;
      speak(text);
    }
  }

  /// Initializes Text-to-Speech with completion handler
  Future<void> initTts(List<String> text) async {
    flutterTts.setCompletionHandler(() {
      if (currentIndex < text.length - 1) {
        currentIndex++;
        speak(text);
      } else {
        isSpeakingCompleted = true;
        currentIndex = 0; // Reset index after completing all text
      }
    });
  }

  /// Requests microphone permissions
  Future<void> requestPermissions() async {
    var status = await Permission.microphone.request();
    if (status.isGranted) {
      print("Microphone permission granted");
    } else {
      print("Microphone permission denied");
    }
  }

  Future<void> reSpeak1() async {
    currentScreenIndex--;
    emit(SpeechRespeak());
  }

  Future<void> reSpeak2() async {
    emit(Speech2Respeak());
  }

  /// Initializes speech recognition
  Future<void> initSpeech() async {
    speechEnabled = await speechToText.initialize();
  }

  /// Starts listening for voice commands
  void startListening(List<String> text) async {
    await speechToText.listen(
      onResult: (result) => _onSpeechResult(result, text),
      localeId: 'ar',
    );
  }

  /// Stops listening for voice commands
  void stopListening() async {
    await speechToText.stop();
  }

  /// Handles voice commands and navigation
  void _onSpeechResult(SpeechRecognitionResult result, List<String> text) {
    _lastWords = result.recognizedWords;
    print(_lastWords);
    if (_lastWords == "التالي") {
      flutterTts.stop();
      navigateToNextScreen();
    } else if (_lastWords == "السابق") {
      if (navigatorKey.currentState != null) {
        navigatorKey.currentState!.pop(
          MaterialPageRoute(builder: (_) => screens[currentScreenIndex]),
        );
      }
    } else if (_lastWords.contains('مساعده') ||
        _lastWords == 'أحتاج الى مساعدة بصرية') {
      print('Navigating to MainBlindScreen');
      flutterTts.stop(); // Stop current TTS before navigating
      if (navigatorKey.currentState != null) {
        navigatorKey.currentState!.pushReplacement(
          MaterialPageRoute(builder: (_) => MaibBlindScreen()),
        );
      }
    }
  }

  /// Navigate to the next screen
  void navigateToNextScreen() {
    if (currentScreenIndex < screens.length - 1) {
      currentScreenIndex++;
      print('Navigating to next screen: $currentScreenIndex');
      flutterTts.stop(); // Stop current TTS before navigating
      if (navigatorKey.currentState != null) {
        navigatorKey.currentState!.push(
          MaterialPageRoute(builder: (_) => screens[currentScreenIndex]),
        );
      }
    } else {
      print("You are already on the last screen.");
    }
  }

  /// Navigate to the previous screen
  void _navigateToPreviousScreen() {
    if (currentScreenIndex > 0) {
      currentScreenIndex--;
      print('Navigating to previous screen: $currentScreenIndex');
      flutterTts.stop(); // Stop current TTS before navigating

      if (navigatorKey.currentState != null) {
        navigatorKey.currentState!.push(
          MaterialPageRoute(builder: (_) => screens[currentScreenIndex]),
        );
      }
    } else {
      print("You are already on the first screen.");
    }
  }

  /// Initializes the cubit state with TTS and speech recognition
  Future<void> initialize(List<String> text) async {
    currentIndex = 0; // Reset to start from the beginning
    await initSpeech();
    await speak(text);
    await initTts(text);
  }
}
