import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:movies_app/common/app_colors.dart';
import 'package:movies_app/common/app_routes.dart';
import 'package:movies_app/common/localization/locale_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/view/forgot_password_screen.dart';
import 'package:movies_app/features/movies/view/login_screen.dart';
import 'package:movies_app/features/movies/view/main_screen.dart';
import 'package:movies_app/features/movies/view/movie_details_screen.dart';
import 'package:movies_app/features/movies/view/onboarding_screen.dart';
import 'package:movies_app/features/movies/view/register_screen.dart';
import 'package:movies_app/features/movies/view/update_profile_screen.dart';
import 'package:movies_app/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeViewModel = LocaleViewModel.instance;
    final isLoggedIn = FirebaseAuth.instance.currentUser != null;

    return ListenableBuilder(
      listenable: localeViewModel,
      builder: (context, _) {
        return MaterialApp(
          title: 'Movies App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: AppColors.black,
          ),
          locale: localeViewModel.locale,
          supportedLocales: LocaleViewModel.supportedLocales,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.onboarding,
          routes: {
            AppRoutes.onboarding: (ctx) => OnboardingScreen(
              onFinish: () =>
                  Navigator.pushReplacementNamed(ctx, AppRoutes.login),
            ),
            AppRoutes.login: (_) => const LoginScreen(),
            AppRoutes.register: (_) => const RegisterScreen(),
            AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
            AppRoutes.home: (_) => const MainScreen(),
            AppRoutes.updateProfile: (_) => const UpdateProfileScreen(),
            AppRoutes.movieDetails: (ctx) => MovieDetailsScreen(
              movie: ModalRoute.of(ctx)!.settings.arguments as MovieModel,
            ),
          },
        );
      },
    );
  }
}