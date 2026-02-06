import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_prefs.dart';
import 'package:evently/ui/auth/forget_password/forget_password_screen.dart';
import 'package:evently/ui/auth/login/login_screen.dart';
import 'package:evently/ui/auth/register/register_screen.dart';
import 'package:evently/ui/home/add_event/add_event_screen.dart';
import 'package:evently/ui/home/edit_event/edit_event_screen.dart';
import 'package:evently/ui/home/event_details/event_details_screen.dart';
import 'package:evently/ui/home/home_screen.dart';
import 'package:evently/ui/onboarding/onboarding_screen.dart';
import 'package:evently/ui/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await AppPrefs.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>();
}

class MyAppState extends State<MyApp> {
  late ThemeMode _themeMode;
  late Locale _locale;

  @override
  void initState() {
    super.initState();
    _themeMode = AppPrefs.getThemeMode();
    _locale = Locale(AppPrefs.getLanguage());
  }

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
      AppPrefs.setThemeMode(themeMode);
    });
  }

  void changeLanguage(Locale locale) {
    setState(() {
      _locale = locale;
      AppPrefs.setLanguage(locale.languageCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        OnboardingScreen.routeName: (context) => const OnboardingScreen(),
        LoginScreen.routeName: (context) => const LoginScreen(),
        RegisterScreen.routeName: (context) => const RegisterScreen(),
        ForgetPasswordScreen.routeName: (context) => const ForgetPasswordScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        AddEventScreen.routeName: (context) => const AddEventScreen(),
        EventDetailsScreen.routeName: (context) => const EventDetailsScreen(),
        EditEventScreen.routeName: (context) => const EditEventScreen(),
      },
      themeMode: _themeMode,
      locale: _locale,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.background,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.backgroundDark,
      ),
    );
  }
}
