import 'package:flutter/cupertino.dart';

import '../../../Constants.dart';

Widget ChooseButtonArabic(
    BuildContext context, Color color, String image, String text, void tap()) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  return GestureDetector(
    onTap: tap,
    child: Container(
      height: height / 14,
      width: width / 1.2,
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image),
            SizedBox(
              width: width / 100,
            ),
            Text(
              text,
              style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    ),
  );
}
