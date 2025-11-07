import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/biometric_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_card_screen.dart';
import 'screens/card_detail_screen.dart';
import 'screens/payment_success_screen.dart';
import 'screens/history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'state/app_state.dart';
import 'state/card_state.dart';
import 'state/history_state.dart';
import 'state/user_state.dart';
import 'ui/localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const WalenApp());
}

class WalenApp extends StatelessWidget {
  const WalenApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => CardState()),
        ChangeNotifierProvider(create: (_) => HistoryState()),
        ChangeNotifierProvider(create: (_) => UserState()),
      ],
      child: Consumer<AppState>(
        builder: (context, appState, _) {
          final ThemeData baseTheme =
              appState.isDarkMode ? ThemeData.dark() : ThemeData.light();

          return MaterialApp(
            title: 'Walen',
            debugShowCheckedModeBanner: false,
            theme: baseTheme.copyWith(
              primaryColor: const Color(0xFF5B4E9D),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF5B4E9D),
                primary: const Color(0xFF5B4E9D),
              ),
              scaffoldBackgroundColor:
                  appState.isDarkMode ? Colors.black87 : Colors.white,
              appBarTheme: AppBarTheme(
                backgroundColor:
                    appState.isDarkMode ? Colors.black87 : Colors.white,
                elevation: 0,
                iconTheme: IconThemeData(
                  color: appState.isDarkMode ? Colors.white : Colors.black87,
                ),
                titleTextStyle: TextStyle(
                  color: appState.isDarkMode ? Colors.white : Colors.black87,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            initialRoute: '/',
            locale: appState.locale,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              AppLocalizationsDelegate(),
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('es'),
            ],
            routes: {
              '/': (context) => const SplashScreen(),
              '/onboarding': (context) => const OnboardingScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/biometric': (context) => const BiometricScreen(),
              '/home': (context) => const HomeScreen(),
              '/add-card': (context) => const AddCardScreen(),
              '/card-detail': (context) => const CardDetailScreen(),
              '/payment-success': (context) => const PaymentSuccessScreen(),
              '/history': (context) => const HistoryScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/edit-profile': (context) => const EditProfileScreen(),
            },
          );
        },
      ),
    );
  }
}
