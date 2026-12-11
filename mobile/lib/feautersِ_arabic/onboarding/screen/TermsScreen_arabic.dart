import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters/onboarding/cubit/onboard_cubit.dart';
import 'package:naba/feauters/onboarding/widgets/ContinueButton.dart';

import '../../../Constants.dart';
import 'ChooseUser_arabic.dart';

class TermsScreenArabic extends StatelessWidget {
  const TermsScreenArabic({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return BlocConsumer<OnboardCubit, OnboardState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = OnboardCubit.get(context);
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
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width / 23,
              vertical: height / 40,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Usage information and consent agreement',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Text(
                    'Welcome to our app, designed to provide an\n empowering experience for Arabic-speaking blind\n users. By using this app, you agree to the following\n terms and acknowledge the privacy practices that\n protect your data and support a safe user\n environment.',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 30,
                  ),
                  Text(
                    '1. Purpose of the App',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Text(
                    'This app is designed to assist blind users by providing\n image recognition, voice assistance, currency detection,\n and text-based functionalities in Arabic. It connects users\n with volunteers and offers tools to increase independence\n in daily life',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 50,
                  ),
                  Text(
                    '2. Data Collection and Usage',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  RichText(
                      text: TextSpan(
                          text: ' Voice and Image Data: ',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 12),
                          children: [
                        TextSpan(
                          text:
                              'To deliver accurate and\n responsive service, our app may collect and process\n audio (voice commands) and visual data (images for\n object recognition). This data is processed on your\n device and may be stored temporarily to improve\n functionality.',
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ])),
                  SizedBox(
                    height: height / 200,
                  ),
                  RichText(
                      text: TextSpan(
                          text: ' Currency Recognition: ',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 12),
                          children: [
                        TextSpan(
                          text:
                              'Currency detection utilizes local\n data processing. We do not store or share this data,\n ensuring user privacy and security.',
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ])),
                  SizedBox(
                    height: height / 200,
                  ),
                  RichText(
                      text: TextSpan(
                          text: ' User Information: ',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 12),
                          children: [
                        TextSpan(
                          text:
                              'Certain data, like device information,\n may be collected to improve app performance and\n ensure security.',
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ])),
                  SizedBox(
                    height: height / 100,
                  ),
                  Text(
                    'We do not sell, share, or disclose user data to third parties.\n Data collected is solely used for enhancing app\n functionality and user experience.',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Text(
                    '3. Consent to Use',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w800),
                  ),
                  SizedBox(
                    height: height / 100,
                  ),
                  Text(
                    'By using this app, you consent to:\nAllowing access to your device’s camera, microphone,\n and other necessary features to use image and voice\n recognition services.\nPermitting us to process voice and image data as\n outlined above to enable core app features.\nIf you do not consent to these terms, you may disable\n specific permissions, but please note that doing so may\n impact app performance.',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Text(
                    '4. Volunteer Support and Interaction',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w800),
                  ),
                  SizedBox(
                    height: height / 100,
                  ),
                  Text(
                    'This app allows volunteers to assist users. All interactions\n with volunteers are monitored to ensure safety and\n respectful communication. Misuse of volunteer assistance,\n offensive language, or inappropriate requests may result in\n restrictions or suspension from the platform.',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Text(
                    '5. Limitation of Liability',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w800),
                  ),
                  SizedBox(
                    height: height / 100,
                  ),
                  Text(
                    'While we strive to provide accurate information and\n assistive services, this app should not be used as a sole\n means of navigating hazardous environments. Users are\n advised to exercise caution in all settings. We are not liable\n for any damages, losses, or errors arising from reliance on\n app services.',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Text(
                    '6. Amendments to Agreement',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w800),
                  ),
                  SizedBox(
                    height: height / 100,
                  ),
                  Text(
                    'We may update this consent agreement from time\n to time to enhance app security, functionality, and compliance.\n Users will be notified of major changes, and continued app\n use after updates implies consent to new terms.',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300),
                  ),
                  SizedBox(
                    height: height / 50,
                  ),
                  Row(
                    children: [
                      IconButton(
                          onPressed: () {
                            cubit.togglePressed();
                          },
                          icon: cubit.ispressed
                              ? Icon(Icons.check_box_outline_blank_rounded)
                              : Icon(Icons.check_box)),
                      Text(
                        'By checking this box, I confirm that I have read,\n understood, and agreed to the terms outlined in the\n Usage Information and Consent Agreement.',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w300,
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: height / 40,
                  ),
                  ContinueButton(context, 'Continue', () {
                    if (cubit.ispressed) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Please Accept The Terms and policy'),
                        backgroundColor: Colors.red,
                      ));
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ChooseUserArabic()),
                      );
                    }
                  })
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
