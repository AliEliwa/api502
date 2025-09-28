import 'package:api/cubit/verify_cubit/verify_otp_cubit.dart';
import 'package:api/views/widgets/coustom_button.dart';
import 'package:api/views/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyPhoneOtpScreen extends StatelessWidget {
  VerifyPhoneOtpScreen({super.key, required this.phone});

  final String? phone;
  final TextEditingController otpController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    print("Phone Number $phone");
    return BlocProvider(
      create: (context) => VerifyOtpCubit(),
      child: BlocConsumer<VerifyOtpCubit, VerifyOtpState>(
        listener: (context, state) {
          if (state is VerifyOtpLoading) {}
          if (state is VerifyOtpLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(VerifyOtpCubit.get(context).verifiedModel!.status ?? ""),
                duration: const Duration(seconds: 3), // مدة ظهوره
                backgroundColor: Colors.green, // لون الخلفية
              ),
            );
          }
          if (state is VerifyOtpError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(VerifyOtpCubit.get(context).verifiedModel!.status ?? ""),
                duration: const Duration(seconds: 3), // مدة ظهوره
                backgroundColor: Colors.green, // لون الخلفية
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: Center(
              child: Form(
                key: _key,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    spacing: 16,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Otp Screen",
                        style: TextStyle(fontSize: 25,
                          fontWeight: FontWeight.w700),),
                      SizedBox(height: 50,),
                      CustomTextFeild(
                          textInputType: TextInputType.number,
                          labelText: "Otp",
                          icon: Icon(Icons.numbers),
                          controller: otpController,
                          validator: (val) {
                            if (val!.isEmpty) {
                              return "Your Otp is Required";
                            }
                            return null;
                          }
                      ),
               state is VerifyOtpLoading ?
               Center(child: CircularProgressIndicator(),):
               CoustomButton(
                        onPressed: () {
                          if (_key.currentState!.validate()) {
                            VerifyOtpCubit.get(context)
                                .sendOtp(
                                phone: phone,
                                otp: otpController.text
                            );

                          }
                        },
                        text: 'Send Otp',
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
