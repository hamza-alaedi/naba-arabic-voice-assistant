import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:naba/Constants.dart';
import 'package:naba/feauters/onboarding/screen/TermsScreen.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../widgets/ContinueButton.dart';
import '../widgets/WeclomeList.dart';

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final stt.SpeechToText speech = stt.SpeechToText();
  int currentIndex = 0;
  bool isListening = false;
  List<String> text = [
    'Image Recognition for Object Detection :Advanced AI image recognition helps blind\n users identify objects around them in real-\ntime, describing scenes, recognizing faces,\n and identifying everyday items for easier\n navigation.',
    'Arabic Voice Assistant : The app includes a voice-activated\n assistant that understands and\n communicates in Arabic, responding to\n commands, providing navigation, and\n assisting with various tasks, specifically\n designed for Arabic-speaking blind users.',
    'Syrian Currency Detection : The app assists users in identifying different\n denominations of Syrian currency, ensuring\n they handle transactions accurately and\n confidently.',
    'Text-to-Speech and Speech-to-Text\n Conversion : Text-to-speech reads out written content,\n while speech-to-text enables users to\n dictate and send messages or commands,\n providing seamless interaction with the app.',
  ];

  @override
  void initState() {
    super.initState();
    initSpeechRecognizer();
    flutterTts.setCompletionHandler(() {
      nextText();
    });
    speak(currentIndex);
  }

  @override
  void dispose() {
    flutterTts.stop(); // Stop any ongoing speech
    super.dispose();
  }

  Future<void> initSpeechRecognizer() async {
    bool available = await speech.initialize(
      onStatus: (val) => print('onStatus: $val'),
      onError: (val) => print('onError: $val'),
    );
    if (available) {
      setState(() => isListening = true);
      startListening();
    }
  }

  void startListening() {
    if (!isListening) return;
    speech.listen(onResult: (val) {
      if (val.recognizedWords.toLowerCase().contains("next")) {
        moveToNextScreen(); // Navigate to the next screen if "next" is detected
        print('next');
      }
    });
  }

  void moveToNextScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TermsScreen()),
    );
  }

  speak(int index) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1);
    await flutterTts.speak(text[index]);
  }

  void nextText() {
    if (currentIndex < text.length - 1) {
      setState(() {
        currentIndex++;
      });
      speak(currentIndex);
    } else {
      flutterTts.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.primary,
        title: Text(
          'Logo',
          style: TextStyle(
              color: AppColors.white,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500),
        ),
      ),
      body: GestureDetector(
        onTap: nextText, // Optional: Advance to the next text on tap
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: height / 40, horizontal: width / 23),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to our App',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: height / 80,
                ),
                Text(
                  'Empowering Independence Through Arabic Accessibility',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: height / 30,
                ),
                WelcomeList(context),
                SizedBox(
                  height: height / 20,
                ),
                ContinueButton(context, 'Continue', moveToNextScreen),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
