import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/Constants.dart';
import 'package:naba/feauters%D9%90_arabic/onboarding/cubit/onboard_cubit_arabic.dart';
import 'package:naba/main.dart';

import '../cubit/blind_user_cubit.dart';

class BlindHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    List<String> text = [
      ',مرحبًا بك في الصفحة الرئيسية.أن كنت تحتاج لمعرفة فئة المال التي تحملها, اضغط مرتين على الشاشة وقل التعرف على العمله.ان كنت تريد التعرف على المكان المتواجد به , قل التعرف على المكان,ان كنت تريد سؤال عن شيء في الصورة اضغط ضغطة في الزاوية اليمنى من الشاشة وقم بالسؤال.',
    ];
    return BlocProvider(
      create: (context) => BlindUserCubit(navigatorKey)
        ..initializeCamera()
        ..initSpeech()
        ..speak(text),
      child: Scaffold(
        floatingActionButtonLocation:
            FloatingActionButtonLocation.miniStartFloat,
        floatingActionButton: BlocBuilder<BlindUserCubit, BlindUserState>(
          builder: (context, state) {
            var cubit = BlindUserCubit.get(context);
            return FloatingActionButton.large(
              backgroundColor: AppColors.primary,
              onPressed: () {
                cubit.toggleRecording(); // Toggle recording on press
              },
              child: Icon(
                state is AudioRecording && state.isrecorde
                    ? Icons.stop // Show stop icon when recording
                    : Icons
                        .keyboard_voice_outlined, // Show mic icon when not recording
              ),
            );
          },
        ),
        body: BlocBuilder<BlindUserCubit, BlindUserState>(
          builder: (context, state) {
            var cubit = BlindUserCubit.get(context);
            var boardCubit = OnboardCubitArabic.get(context);

            return PopScope(
              canPop: true,
              onPopInvoked: (e) async {
                await boardCubit.reSpeak2();
              },
              child: Stack(
                children: [
                  if (state is CameraInitialized)
                    SizedBox(
                      height: height,
                      width: width,
                      child: GestureDetector(
                        onDoubleTap: () {
                          cubit.speakDoubleTap(text);
                        },
                        onTap: () {
                          cubit.speakNext(text);
                        },
                        child: CameraPreview(state.cameraController),
                      ),
                    ),
                  if (state is CameraInitialized)
                    Positioned(
                      top: height / 1.4,
                      right: width / 3,
                      child: Row(
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  cubit.sendImageToBackend();
                                },
                                child: Container(
                                  width: width / 5,
                                  height: height / 12,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: AppColors.white,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'ل.س',
                                      style: TextStyle(
                                          color: AppColors.primary,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                'التعرف على \nالعملة',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: width / 15,
                          ),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  cubit.sendImageToBackend();
                                },
                                child: Container(
                                  width: width / 5,
                                  height: height / 12,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: AppColors.white,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.image,
                                      color: AppColors.primary,
                                      size: 28,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                'التعرف على \nالمكان',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  if (state is CameraLoading ||
                      state is SendingImage ||
                      state is VoiceLoading)
                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.5), // Dim background
                        child: const Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation(Colors.blue),
                          ),
                        ),
                      ),
                    ),
                  if (state is CameraError)
                    Center(
                      child: Text(
                        state.error,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
