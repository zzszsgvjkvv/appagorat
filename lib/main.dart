import 'package:appagorat/appcore/core.dart';
import 'package:appagorat/feature/authentication/app_language/cubit/language_cubit.dart';
import 'package:appagorat/feature/authentication/welcomescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [],

      child: BlocBuilder<LanguageCubit, LanguageappgeState>(
        builder: (context, state) {
          if (state is Languagechange) {
            return MaterialApp(
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: child!,
                );
              },

              locale: Locale(state.languagecode),
              supportedLocales: const [Locale("ar"), Locale("en")],
              title: 'ILAANGUAGE',
              localeResolutionCallback: funlocaleResolutionCallback,
              // localizationsDelegates: localizationsDelegate,
              debugShowCheckedModeBanner: false,

              theme: AppTheme.lightTheme,

              home: SplashPage(),
            );
          } else {
            return SizedBox();
          }
          // const MyHomePage(title: 'Flutter Demo Home Page'),
        },
      ),
    );
  }
}


/*return MaterialApp(
            title: 'LinguistMentor',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              scaffoldBackgroundColor: const Color(0xFFF4FAFF), // bg-surface
              fontFamily: 'WorkSans',
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF4352A5),
                onPrimary: Color(0xFFFFFFFF),
                primaryContainer: Color(0xFF5C6BC0),
                secondary: Color(0xFF006A63),
                onSecondary: Color(0xFFFFFFFF),
                secondaryContainer: Color(0xFF8BF1E6),
                surface: Color(0xFFF4FAFF),
                onSurface: Color(0xFF111D23),
                surfaceVariant: Color(0xFFD7E4EC),
                onSurfaceVariant: Color(0xFF454651),
                outline: Color(0xFF767683),
                error: Color(0xFFBA1A1A),
              ),
            ), */