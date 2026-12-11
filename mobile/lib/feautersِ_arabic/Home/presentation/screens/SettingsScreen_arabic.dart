import 'package:flutter/material.dart';

import '../../../../Constants.dart';
import '../widgets/SettingsWidget/titlebutton.dart';

class SettingsscreenArabic extends StatelessWidget {
  const SettingsscreenArabic({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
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
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width / 20,
            vertical: height / 60,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الحساب',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              titleButton(
                () {},
                'التفاصيل الشخصية',
                Icons.person_outline,
              ),
              titleButton(
                () {},
                'ضبط معدل الكلام',
                Icons.keyboard_voice_outlined,
              ),
              SizedBox(
                height: height / 40,
              ),
              Text(
                'الخصوصية و الأمان',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              titleButton(
                () {},
                'مسح النشاط الأخير',
                Icons.cancel,
              ),
              titleButton(
                () {},
                'تاريخ التفاعل التطوعي',
                Icons.history,
              ),
              SizedBox(
                height: height / 40,
              ),
              Text(
                'الأعدادات العامة',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              titleButton(
                () {},
                'تحديثات التطبيق',
                Icons.refresh,
              ),
              titleButton(
                () {},
                'المساعدة والدعم',
                Icons.settings_applications_outlined,
              ),
              titleButton(
                () {},
                'التغذية المرجعية',
                Icons.info_outline,
              ),
              SizedBox(
                height: height / 20,
              ),
              Container(
                height: height / 12,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.secondary,
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.login,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: width / 40,
                      ),
                      Text(
                        'تسجيل الخروج',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
