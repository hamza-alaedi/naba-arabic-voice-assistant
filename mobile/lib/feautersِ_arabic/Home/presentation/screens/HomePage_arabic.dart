import 'package:flutter/material.dart';

import '../../../../Constants.dart';

class HomepageArabic extends StatelessWidget {
  const HomepageArabic({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: height / 40,
              horizontal: width / 15,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'مرحبا بعودتك!',
                  style: TextStyle(
                    color: Color(0xff5D5D5D),
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'محمد حلواني',
                      style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.notifications,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: height / 20,
          ),
          Center(
            child: Image.asset('images/home.png'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width / 15,
            ),
            child: Column(
              children: [
                Container(
                  height: height / 12,
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xffF5F5F5),
                  ),
                  child: Center(
                    child: Text(
                      'سوف تتلقى إشعارا عندما يحتاج شخص ما إلى مساعدتك!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: height / 80,
                ),
                Container(
                  height: height / 15,
                  width: width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.primary,
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(
                          width: width / 60,
                        ),
                        Text(
                          'تعلم كيفية تقديم المساعدة',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
