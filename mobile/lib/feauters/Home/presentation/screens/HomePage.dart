import 'package:flutter/material.dart';

import '../../../../Constants.dart';
import '../../../auth/presentation/widgets/SignupButton.dart';

class Homepage extends StatelessWidget {
  const Homepage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Column(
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
                'Welcome back!',
                style: TextStyle(
                  color: Color(0xff5D5D5D),
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Mohamad Helwani',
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
                    'You will receive a notification when someone needs your help!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: height / 40,
              ),
              SignupButton(
                  context,
                  Icons.arrow_forward,
                  'Learn how to give a help',
                  AppColors.primary,
                  Colors.white,
                  FontWeight.normal,
                  () {})
            ],
          ),
        ),
      ],
    );
  }
}
