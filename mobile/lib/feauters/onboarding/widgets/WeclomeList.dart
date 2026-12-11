import 'package:flutter/material.dart';

Widget WelcomeList(BuildContext context) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  List<String> main = [
    'Image Recognition for Object Detection',
    'Arabic Voice Assistant',
    'Syrian Currency Detection',
    'Text-to-Speech and Speech-to-Text\n Conversion'
  ];
  List<String> desc = [
    'Advanced AI image recognition helps blind\n users identify objects around them in real-\ntime, describing scenes, recognizing faces,\n and identifying everyday items for easier\n navigation.',
    'The app includes a voice-activated\n assistant that understands and\n communicates in Arabic, responding to\n commands, providing navigation, and\n assisting with various tasks, specifically\n designed for Arabic-speaking blind users.',
    'The app assists users in identifying different\n denominations of Syrian currency, ensuring\n they handle transactions accurately and\n confidently.',
    'Text-to-speech reads out written content,\n while speech-to-text enables users to\n dictate and send messages or commands,\n providing seamless interaction with the app.'
  ];
  List<String> image = [
    'images/l1.png',
    'images/l2.png',
    'images/l3.png',
    'images/l4.png',
  ];
  List<Color> colors = [
    Color(0xffFFC14F).withOpacity(0.3),
    Color(0xff55FF4F).withOpacity(0.3),
    Color(0xff4FD3FF).withOpacity(0.3),
    Color(0xff4D00DB).withOpacity(0.3),
  ];
  return SizedBox(
    height: height / 1.75,
    child: ListView.separated(
        itemBuilder: (context, index) {
          return Row(
            children: [
              CircleAvatar(
                backgroundColor: colors[index],
                child: Image.asset(image[index]),
                radius: 30,
              ),
              SizedBox(
                width: width / 15,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    main[index],
                    style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(
                    height: height / 300,
                  ),
                  Text(
                    desc[index],
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w300),
                  ),
                ],
              )
            ],
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(
            height: height / 50,
          );
        },
        itemCount: 4),
  );
}
