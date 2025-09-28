import 'dart:developer';

import 'package:api/models/signup_model.dart';
import 'package:api/shared/constant.dart';
import 'package:api/shared/end_point.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit() : super(SignupInitial());

  static SignupCubit get(context) => BlocProvider.of(context);
  SignUpModel? signUpModel;
  final dio = Dio();

  signUp({required String? phone,required String? name,required String? password}) async {
    emit(SignupLoading());
    try {
      Response response = await dio.post(
        "$baseUrl$logIn",
        data: {
          'phone' : phone,
          'name': name,
          'password': password,
        },
      );
      signUpModel = SignUpModel.fromJson(response.data);
      log("message Response of LogIn ${signUpModel!.data!.user!.phone}");
      log("message Response of LogIn ${signUpModel!.data!.otp}");
      emit(SignupLoaded());
    } catch (e) {
      log("message Error for LogIn ${e.toString()}");
      emit(SignupError(error: e.toString()));
    }
  }



}
