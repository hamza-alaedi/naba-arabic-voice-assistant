import 'package:flutter/material.dart';

import '../../../Constants.dart';

Widget Arabic(BuildContext context, String text, void tap()) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  return GestureDetector(
    onTap: tap,
    child: Container(
      height: height / 15,
      width: width,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    ),
  );
}
