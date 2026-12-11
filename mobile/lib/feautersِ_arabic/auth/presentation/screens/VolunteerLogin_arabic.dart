import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/auth/presentation/cubit/auth_cubit_arabic.dart';
import 'package:naba/feauters/Home/presentation/screens/HomePage.dart';
import 'package:naba/feauters/auth/presentation/widgets/SignupButton.dart';

import '../../../../Constants.dart';
import '../widgets/TextInputSignup_arabic.dart';

class VolunteerloginArabic extends StatelessWidget {
  const VolunteerloginArabic({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return BlocConsumer<AuthCubitArabic, AuthStateArabic>(
      listener: (context, state) {
        if (state is LoginFaield) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        var cubit = AuthCubitArabic.get(context);
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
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
              body: Stack(
                children: [
                  SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(children: [
                        Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: height / 40,
                              horizontal: width / 15,
                            ),
                            child: Column(children: [
                              const Text(
                                'مرحباً بك من جديد، لقد افتقدناك!',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 30),
                              ),
                              SizedBox(
                                height: height / 25,
                              ),
                              SignUpTextArabic(
                                  cubit.emailController, 'البريد الالكتروني'),
                              SizedBox(height: height / 30),
                              SignUpTextArabic(
                                  cubit.passwordController, 'كلمة السر'),
                              SizedBox(height: height / 30),
                              SignupButton(
                                  context,
                                  Icons.arrow_forward,
                                  'تسجيل الدخول',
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
                                    'هل نسيت كلمة المرور؟',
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
                                              create: (context) =>
                                                  AuthCubitArabic(),
                                              child: VolunteerloginArabic(),
                                            ),
                                          ));
                                    },
                                    child: const Text(
                                      'انقر هنا',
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
                                'أو',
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
                              'التسجيل باستخدام جوجل',
                              AppColors.white,
                              AppColors.black,
                              FontWeight.bold, () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Homepage()));
                          }),
                        ),
                      ])),
                  if (state is LoginLoading) ...[
                    ModalBarrier(
                      color: Colors.black.withOpacity(0.5),
                      dismissible: false,
                    ),
                    const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ],
                ],
              )),
        );
      },
    );
  }
}
