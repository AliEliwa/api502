import 'dart:developer';

import 'package:api/models/verify_model.dart';
import 'package:api/shared/constant.dart';
import 'package:api/shared/end_point.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit() : super(VerifyOtpInitial());

  static VerifyOtpCubit get(context) => BlocProvider.of(context);

  VerifiedModel? verifiedModel;

  final dio = Dio();

  sendOtp({required String? phone,required String? otp}) async {
    emit(VerifyOtpLoading());
    try {
      Response response = await dio.post(
        "$baseUrl$verifyPhone",
        data: {
          'phone' : phone,
          'otp': otp,
        },
      );
      verifiedModel = VerifiedModel.fromJson(response.data);
      log("message Response of LogIn ${verifiedModel!.data!.user!.phone}");
      log("message Response of LogIn ${verifiedModel!.data!.accessToken}");
      emit(VerifyOtpLoaded());
    } catch (e) {
      log("message Error for LogIn ${e.toString()}");
      emit(VerifyOtpError(error: e.toString()));
    }
  }

}
