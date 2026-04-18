import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// Importaciones de servicios y proveedores
import 'package:cryptovision_dashboard/data/services/api_service.dart';
import 'package:cryptovision_dashboard/presentation/providers/coin_provider.dart';
import 'package:cryptovision_dashboard/presentation/screens/home_screen.dart';
import 'package:cryptovision_dashboard/presentation/screens/main_screen.dart';

void main() {
  // Inyección de dependencias
  final apiService = ApiService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CoinProvider(apiService),
        ),
      ],
      child: const CryptoVisionApp(),
    ),
  );
}

class CryptoVisionApp extends StatelessWidget {
  const CryptoVisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CryptoVision Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: const Color(0xFF0A0E12),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
      ),
      home: const MainScreen(),
    );
  }
}
