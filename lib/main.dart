import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_options.dart';
import 'di/locator.dart';
import 'features/authentication/auth_bloc.dart';
import 'features/authentication/login_screen.dart';
import 'features/feedback/feedback_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; 
import 'package:firebase_auth/firebase_auth.dart';
import 'features/feedback/user_details_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env"); 
  setupLocator();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (context) => AuthBloc()),
        BlocProvider(create: (_) => FeedbackBloc()),
      ],
      child: MaterialApp(
        title: 'Remoteward Feedback',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.cyan[600]!,
            brightness: Brightness.light,
          ),

          // 1. Modern Global Typography
          textTheme: GoogleFonts.plusJakartaSansTextTheme(
            Theme.of(context).textTheme,
          ).copyWith(
            headlineMedium: const TextStyle(
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),

          ),

          // 2. Global AppBar Styling
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.cyan,
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            // Wrap the TextStyle in GoogleFonts!
            titleTextStyle: GoogleFonts.plusJakartaSans(
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 3. Global Button Styling
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.cyan[600],
              foregroundColor: Colors.white,
              elevation: 2,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              // CRUCIAL FIX: Wrap the TextStyle in the Google Font
              textStyle: GoogleFonts.plusJakartaSans(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          scaffoldBackgroundColor: Colors.cyan[50], 
        ),
        home: FirebaseAuth.instance.currentUser != null 
            ? const UserDetailsScreen() 
            : const LoginScreen(),
      ),
    );
  }
}