import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters/Home/presentation/screens/HomePage.dart';
import 'package:naba/feauters/auth/presentation/cubit/auth_cubit.dart';
import 'package:naba/feauters/auth/presentation/widgets/SignupButton.dart';

import '../../../../Constants.dart';
import '../widgets/TextInputSignup.dart';

class Volunteerlogin extends StatelessWidget {
  const Volunteerlogin({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AuthCubit.get(context);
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
            body: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(children: [
                  Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: height / 40,
                        horizontal: width / 15,
                      ),
                      child: Column(children: [
                        const Text(
                          'Welcome Back, We Missed You!',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                        SizedBox(
                          height: height / 25,
                        ),
                        SignUpText(cubit.emailController, 'Email'),
                        SizedBox(height: height / 30),
                        SignUpText(cubit.passwordController, 'Password'),
                        SizedBox(height: height / 30),
                        SignupButton(
                            context,
                            Icons.arrow_forward,
                            'Login',
                            AppColors.primary,
                            AppColors.white,
                            FontWeight.normal, () {
                          cubit.loginValidate(context);
                        }),
                        SizedBox(
                          height: height / 40,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Forgotten your password?',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider(
                                        create: (context) => AuthCubit(),
                                        child: Volunteerlogin(),
                                      ),
                                    ));
                              },
                              child: const Text(
                                'Click here',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ])),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Divider(
                          color: Color(0xff5D5D5D),
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          'or',
                          style: TextStyle(color: Color(0xff5D5D5D)),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: Color(0xff5D5D5D),
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height / 80,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: height / 40,
                      horizontal: width / 15,
                    ),
                    child: SignupButton(
                        context,
                        'images/google.png',
                        'Sign in with google',
                        AppColors.white,
                        AppColors.black,
                        FontWeight.bold, () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Homepage()));
                    }),
                  ),
                ])));
      },
    );
  }
}
