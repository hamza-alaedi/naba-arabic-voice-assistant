import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/auth/presentation/cubit/auth_cubit_arabic.dart';
import 'package:naba/feauters/auth/presentation/cubit/auth_cubit.dart';

import '../../../../Constants.dart';

Widget SignupButtonArabic(BuildContext context, dynamic icon, String text,
    Color color, Color textcolor, FontWeight wiegth, void tap()) {
  double height = MediaQuery.of(context).size.height;
  double width = MediaQuery.of(context).size.width;
  return BlocConsumer<AuthCubit, AuthState>(
    listener: (context, state) {
      if (state is FillTextArabic) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('يرجى ملئ جميع البيانات'),
            backgroundColor: Colors.red,
          ),
        );
      }
    },
    builder: (context, state) {
      var cubit = AuthCubitArabic.get(context);
      return GestureDetector(
        onTap: tap,
        child: Container(
          height: height / 15,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: color,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon is IconData
                  ? Icon(icon, color: AppColors.white)
                  : Image.asset(icon),
              SizedBox(
                width: width / 60,
              ),
              Center(
                child: Text(
                  text,
                  style: TextStyle(
                    color: textcolor,
                    fontSize: 16,
                    fontWeight: wiegth,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
