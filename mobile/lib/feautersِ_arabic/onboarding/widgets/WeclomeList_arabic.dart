import 'package:flutter/material.dart';

Widget WelcomeListArabic(BuildContext context) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  List<String> desc = [
    'تساعد تقنية التعرف على الصور المتقدمة بالذكاء\n الاصطناعي المستخدمين المكفوفين على تحديد الأشياء\n المحيطة بهم في الوقت الفعلي، ووصف المشاهد،\n والتعرف على الوجوه، وتحديد العناصر اليومية لتسهيل\n التنقل.',
    'يتضمن التطبيق مساعدًا صوتيًا يفهم ويتواصل باللغة \nالعربية، ويستجيب للأوامر، ويوفر الملاحة، ويساعد في\n مهام مختلفة، وهو مصمم خصيصًا للمستخدمين\n المكفوفين الناطقين باللغة العربية.',
    'يساعد التطبيق المستخدمين على التعرف على الفئات \nالمختلفة للعملة السورية، مما يضمن تعاملهم مع \nالمعاملات بدقة وثقة.',
    'تتيح خاصية تحويل النص إلى كلام قراءة المحتوى\n المكتوب، في حين تتيح خاصية تحويل الكلام إلى نص\n للمستخدمين إملاء الرسائل أو الأوامر وإرسالها، مما يوفر\n تفاعلًا سلسًا مع التطبيق.'
  ];
  List<String> main = [
    'التعرف على الصور لاكتشاف الكائنات',
    'مساعد صوتي باللغة العربية',
    'كشف العملة السورية',
    'تحويل النص إلى كلام وتحويل الكلام إلى نص',
  ];
  List<String> image = [
    'images/l1.png',
    'images/l2.png',
    'images/l3.png',
    'images/l4.png',
  ];
  List<Color> colors = [
    Color(0xffFFC14F).withOpacity(0.1),
    Color(0xff55FF4F).withOpacity(0.1),
    Color(0xff4FD3FF).withOpacity(0.1),
    Color(0xff4D00DB).withOpacity(0.1),
  ];

  return SizedBox(
    height: height / 1.75,
    child: Directionality(
      textDirection: TextDirection.rtl,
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
                width: width / 20,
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
        itemCount: 4,
      ),
    ),
  );
}
