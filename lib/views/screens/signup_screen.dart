import 'dart:developer';
import 'package:api/views/screens/verify_phone_otp_screen.dart';
import 'package:api/views/widgets/coustom_button.dart';
import 'package:api/cubit/localization_cubit/localization_cubit.dart';
import 'package:api/cubit/login_cubit/login_cubit.dart';
import 'package:api/cubit/signup_cubit/signup_cubit.dart';
import 'package:api/shared/constant.dart';
import 'package:api/views/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../generated/l10n.dart';
class SignUpScreen extends StatefulWidget {
 const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
  @override
  Widget build(BuildContext context) {
    final localeCubit = context.read<LocaleCubit>();
    var cubit = SignupCubit.get(context);
    return BlocConsumer<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state is SignupLoading) {}
        if (state is SignupLoaded) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("${cubit.signUpModel!.data!.otp}"),
              duration: const Duration(seconds: 3), // مدة ظهوره
              backgroundColor: Colors.green, // لون الخلفية
            ),
          );
          Navigator.push(context, MaterialPageRoute(
              builder: (context)=> VerifyPhoneOtpScreen(phone:"+2${phoneController.text}",),),);
        }
        if (state is SignupError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(cubit.signUpModel!.message  ?? ""),
              duration: const Duration(seconds: 3), // مدة ظهوره
              backgroundColor: Colors.green, // لون الخلفية
            ),
          );
        }
      },
      builder: (context, state) {
        log("state $state");
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: _key,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: (){
                        localeCubit.toggleLanguage();
                      },
                      child: Row(
                        children: [
                          Icon(Icons.language, size: 40),
                          Icon(Icons.keyboard_arrow_down, size: 40),
                        ],
                      ),
                    ),
                    SizedBox(height: 200),
                    Text(
                     S.of(context).Localization,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextFeild(
                      textInputType: TextInputType.text,
                      labelText: S.of(context).email,
                      icon: Icon(Icons.person),
                      controller: nameController,
                      validator: (value) {
                        if (value!.isEmpty || value == null) {
                          return "plz enter ur email";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    CustomTextFeild(
                      textInputType: TextInputType.number,
                      labelText: S.of(context).phone,
                      icon: Icon(Icons.phone),
                      controller: phoneController,
                      validator: (value) {
                        if (value!.isEmpty || value == null) {
                          return "plz enter ur email";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    CustomTextFeild(
                      textInputType: TextInputType.visiblePassword,
                      labelText: S.of(context).password,
                      icon: Icon(Icons.lock),
                      controller: passwordController,
                      validator: (val) {
                        if (val!.isEmpty || val == null) {
                          return "plz enter ur password";
                        }
                        if (val.length < 5 && val.length < 10) {
                          return "Enter a vaild Password";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    state is SignupLoading
                        ? Center(child: CircularProgressIndicator())
                        : CoustomButton(
                            text: S.of(context).Login,
                            onPressed: () {
                              if (_key.currentState!.validate()) {
                                cubit.signUp(
                                  name: nameController.text,
                                  password: passwordController.text,
                                  phone: "+2${phoneController.text}"
                                );
                              }
                            },
                          ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
