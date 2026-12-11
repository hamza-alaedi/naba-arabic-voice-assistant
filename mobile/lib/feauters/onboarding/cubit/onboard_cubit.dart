import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';

part 'onboard_state.dart';

class OnboardCubit extends Cubit<OnboardState> {
  OnboardCubit() : super(OnboardInitial());

  static OnboardCubit get(context) => BlocProvider.of(context);
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool ispressed = false;
  bool isListening = false;
  int currentIndex = 0;
  List<String> text = [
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
  final FlutterTts flutterTts = FlutterTts();
  void togglePressed() {
    ispressed = !ispressed;
    emit(Checkboctoogle(ispressed));
  }
}
