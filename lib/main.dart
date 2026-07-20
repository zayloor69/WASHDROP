import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/order_provider.dart';
import 'providers/user_provider.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const WashDropApp());
}

class WashDropApp extends StatelessWidget {
  const WashDropApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'WASHDROP',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          textTheme: GoogleFonts.poppinsTextTheme(
            Theme.of(context).textTheme,
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Broken White
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF81CCF9),
            primary: const Color(0xFF81CCF9),
            secondary: const Color(0xFF1E2E52),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
