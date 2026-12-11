import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Constants.dart';
import '../../Blinduser/screens/MainBlindScreen.dart';
import '../../auth/presentation/screens/VolunterSigup_arabic.dart';
import '../cubit/onboard_cubit_arabic.dart';
import '../widgets/ChooseButton_arabic.dart';

class ChooseUserArabic extends StatelessWidget {
  ChooseUserArabic({Key? key}) : super(key: key);

  final List<String> text = [
    '',
    'انضم إلى تطبيقنا\n واستمتع بالعالم من\n منظور جديد.',
    'أحتاج الى مساعدة بصرية',
    'انا هنا للتطوع',
  ];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return BlocConsumer<OnboardCubitArabic, OnboardStateArabic>(
      listener: (context, state) async {
        print(state);
        if (state is Speech2Respeak) {
          var cubit = OnboardCubitArabic.get(context);
          for (var e in text) {
            await cubit.flutterTts.stop();
          }
          cubit.initialize(text);
        }
      },
      builder: (context, state) {
        var cubit = OnboardCubitArabic.get(context);
        cubit.initialize(text);
        return PopScope(
          canPop: true,
          onPopInvoked: (didPop) async {
            await cubit.reSpeak1();
          },
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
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
            body: GestureDetector(
              onDoubleTap: () => cubit.speakDoubleTap(text),
              onTap: () => cubit.speakNext(text),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: height / 40,
                        horizontal: width / 23,
                      ),
                      child: Text(
                        text[1],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Image.asset('images/man.png'),
                        SizedBox(height: height / 20),
                        ChooseButtonArabic(
                          context,
                          AppColors.primary,
                          'images/back.png',
                          text[2],
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MaibBlindScreen(),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: height / 100),
                        ChooseButtonArabic(
                          context,
                          AppColors.third,
                          'images/i2.png',
                          text[3],
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const VoluntersigupArabic(),
                              ),
                            );
                            cubit.flutterTts.stop();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
