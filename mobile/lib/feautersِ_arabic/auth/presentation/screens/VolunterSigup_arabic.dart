import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naba/feauters%D9%90_arabic/auth/presentation/cubit/auth_cubit_arabic.dart';
import 'package:naba/feauters%D9%90_arabic/auth/presentation/screens/VolunteerLogin_arabic.dart';

import '../../../../Constants.dart';
import '../../../../feauters/auth/presentation/widgets/SignupButton.dart';
import '../../../../feauters/auth/presentation/widgets/TextInputSignup.dart';

class VoluntersigupArabic extends StatelessWidget {
  const VoluntersigupArabic({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => AuthCubitArabic(),
      child: BlocConsumer<AuthCubitArabic, AuthStateArabic>(
        listener: (context, state) {
          if (state is SignUpFailed) {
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
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: height / 40,
                        horizontal: width / 15,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'اختر الطريقة المفضلة\n لديك للانضمام إلى\n مجتمعنا',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 30),
                          ),
                          SizedBox(height: height / 25),
                          SignUpText(cubit.firstNameController, 'الاسم الاول'),
                          SizedBox(height: height / 30),
                          SignUpText(cubit.lastNameController, 'الاسم الاخير'),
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
                            FontWeight.normal,
                            () {
                              cubit.validateFields(context);
                            },
                          ),
                          SizedBox(height: height / 40),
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
                                          builder: (context) =>
                                              VolunteerloginArabic()));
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
                          const SizedBox(height: 10),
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
                          SizedBox(height: height / 80),
                          SignupButton(
                            context,
                            'images/google.png',
                            'التسجيل باستخدام جوجل',
                            AppColors.white,
                            AppColors.black,
                            FontWeight.bold,
                            () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (state is SignUpLoading) ...[
                    ModalBarrier(
                      color: Colors.black.withOpacity(0.5),
                      dismissible: false,
                    ),
                    const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
