part of 'signup_cubit.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {}
final class SignupLoading extends SignupState {}
final class SignupLoaded extends SignupState {}
final class SignupError extends SignupState {
  String? error;
  SignupError({required this.error});
}
