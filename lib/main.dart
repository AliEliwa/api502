import 'package:api/cubit/localization_cubit/localization_cubit.dart';
import 'package:api/cubit/login_cubit/login_cubit.dart';
import 'package:api/cubit/signup_cubit/signup_cubit.dart';
import 'package:api/generated/l10n.dart';
import 'package:api/views/screens/signup_screen.dart';
import 'package:api/shared/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(BlocProvider(
    create: (context) => LocaleCubit(),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        return MaterialApp(
            title: 'Flutter Demo',
            locale: locale,
            supportedLocales: const [
              Locale('en'),
              Locale('ar'),
            ],
            localizationsDelegates: [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: BlocProvider(
              create: (context) => SignupCubit(),
              child: SignUpScreen(),
            ));
      },
    );
  }
}
