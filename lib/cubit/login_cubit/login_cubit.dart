import 'dart:developer';

import 'package:api/models/login_models.dart';
import 'package:api/shared/constant.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);
  final dio = Dio();
  LogInModel? logInModel;

  logIn({
    required String? email,
    required String? password}) async {
    emit(LoginLoading());
    try {
      Response response = await dio.post(
        "$baseUrl/login",
        data: {'email': email, 'password': password},
      );
      logInModel = LogInModel.fromJson(response.data);
      log("message Response of LogIn ${logInModel!.data!.userId}");
      log("message Response of LogIn ${logInModel!.data!.userName}");
      emit(LoginSuccsses());
    } catch (e) {
      log("message Error for LogIn ${e.toString()}");
      emit(LoginError(error: e.toString()));
    }
  }
}
