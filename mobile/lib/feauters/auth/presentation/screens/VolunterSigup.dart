import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/auth/presentation/cubit/auth_cubit_arabic.dart';

import '../../../../Constants.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/SignupButton.dart';
import '../widgets/TextInputSignup.dart';
import 'VolunteerLogin.dart';

class Voluntersigup extends StatelessWidget {
  const Voluntersigup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = AuthCubitArabic.get(context);
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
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
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: height / 40,
                        horizontal: width / 15,
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'اختر الطريقة المفضلة\n لديك للانضمام إلى\n مجتمعنا',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 30),
                            ),
                            SizedBox(
                              height: height / 25,
                            ),
                            SignUpText(
                                cubit.firstNameController, 'الاسم الاول'),
                            SizedBox(height: height / 30),
                            SignUpText(
                                cubit.lastNameController, 'الاسم الاخير'),
                            SizedBox(height: height / 40),
                            SignUpText(
                                cubit.emailController, 'البريد الالكتروني'),
                            SizedBox(height: height / 40),
                            SignUpText(cubit.passwordController, 'كلمة السر'),
                            SizedBox(height: height / 20),
                            SignupButton(
                                context,
                                Icons.arrow_forward,
                                'التسجيل',
                                AppColors.primary,
                                AppColors.white,
                                FontWeight.normal, () {
                              cubit.validateFields(context);
                            }),
                            SizedBox(
                              height: height / 40,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'هل لديك حساب',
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
                                    'التسجيل',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: height / 150,
                            ),
                          ],
                        ),
                      ),
                    ),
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
                          'التسجيل باستحدام جوجل',
                          AppColors.white,
                          AppColors.black,
                          FontWeight.bold,
                          () {}),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
