import 'package:flutter/material.dart';

import '../../../Constants.dart';
import '../../auth/presentation/screens/VolunterSigup.dart';
import '../widgets/ChooseButton.dart';

class ChooseUser extends StatelessWidget {
  const ChooseUser({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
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
          vertical: height / 40,
          horizontal: width / 23,
        ),
        child: Column(
          children: [
            Text(
              'Join our app and experience the world with a new perspective.',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
            SizedBox(
              height: height / 40,
            ),
            Image.asset('images/man.png'),
            SizedBox(
              height: height / 20,
            ),
            ChooseButton(context, AppColors.primary, 'images/back.png',
                'I Need Visual Assistance', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Voluntersigup()),
              );
            }),
            SizedBox(
              height: height / 100,
            ),
            ChooseButton(context, AppColors.third, 'images/i2.png',
                'Im Here to Volunteer', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Voluntersigup()),
              );
            }),
          ],
        ),
      ),
    );
  }
}
