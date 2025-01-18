import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiinue/localization/localization.dart';
import 'package:jiinue/routes/routes.dart';
import 'package:jiinue/themes/app_colors.dart';

void main() {
  runApp(
    ProviderScope(
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizationState =
        ref.watch(localizationViewModel); // Watch the localization state
    //
    // Screen utils used for screen perfectly
    //
    return ScreenUtilInit(
      designSize: Size(
        MediaQuery.sizeOf(context).width,
        MediaQuery.sizeOf(context).height,
      ),
      child: MaterialApp(
        title: 'Jiinue',
        debugShowCheckedModeBanner: false,

        ///
        /// Theme
        ///
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.white,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),

        ///
        /// Langauge Area
        ///
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          AppLocalizationDelegate(),
        ],
        supportedLocales: [
          const Locale('en', ''),
          const Locale('sw', ''),
          const Locale('fr', ''),
          const Locale('es', ''),
          const Locale('de', ''),
        ],
        locale: localizationState.locale,

        ///
        /// Splash Screen
        ///
        initialRoute: AppRoutes.splash,

        ///
        /// Routes
        ///
        routes: AppRoutes.getRoutes(),
      ),
    );
  }
}
