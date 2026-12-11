import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/Constants.dart';
import 'package:naba/feauters%D9%90_arabic/onboarding/cubit/onboard_cubit_arabic.dart';

import '../widgets/ContinueButton_arabic.dart';
import '../widgets/WeclomeList_arabic.dart';

class WelcomeScreenArabic extends StatelessWidget {
  final List<String> text = [
    '',
    'مرحباً بك في تطبيقنا',
    'تعزيز الاستقلال من خلال إمكانية الوصول باللغة العربية',
    'التعرف على الصور لاكتشاف الكائنات',
    'تساعد تقنية التعرف على الصور المتقدمة بالذكاء الاصطناعي المستخدمين المكفوفين على تحديد الأشياء المحيطة بهم في الوقت الفعلي، ووصف المشاهد، والتعرف على الوجوه، وتحديد العناصر اليومية لتسهيل التنقل.',
    'مساعد صوتي باللغة العربية',
    'يتضمن التطبيق مساعدًا صوتيًا يفهم ويتواصل باللغة العربية، ويستجيب للأوامر، ويوفر الملاحة، ويساعد في مهام مختلفة، وهو مصمم خصيصًا للمستخدمين المكفوفين الناطقين باللغة العربية.',
    'كشف العملة السورية',
    'يساعد التطبيق المستخدمين على التعرف على الفئات المختلفة للعملة السورية، مما يضمن تعاملهم مع المعاملات بدقة وثقة.',
    'تحويل النص إلى كلام وتحويل الكلام إلى نص',
    'تتيح خاصية تحويل النص إلى كلام قراءة المحتوى المكتوب، في حين تتيح خاصية تحويل الكلام إلى نص للمستخدمين إملاء الرسائل أو الأوامر وإرسالها، مما يوفر تفاعلًا سلسًا مع التطبيق.',
  ];
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return BlocConsumer<OnboardCubitArabic, OnboardStateArabic>(
      listener: (context, state) async {
        if (state is SpeechRespeak) {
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
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.primary,
            title: Text(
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
            onTap: () {
              cubit.speakNext(text);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: height / 40,
                horizontal: width / 23,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'مرحباً بك في تطبيقنا!',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 30,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: height / 80),
                    Text(
                      'تعزيز الاستقلال من خلال إمكانية الوصول باللغة العربية',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: height / 30),
                    WelcomeListArabic(context),
                    SizedBox(height: height / 20),
                    Arabic(context, 'متابعة', () {
                      cubit.navigateToNextScreen();
                    }),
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
