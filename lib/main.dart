import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/ecossistemas_screen.dart';
import 'screens/simulador_screen.dart';
import 'screens/educativa_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/creditos_screen.dart';
import 'screens/animais_screen.dart';
import 'screens/plantas_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const EcoConscienteApp());
}

class EcoConscienteApp extends StatelessWidget {
  const EcoConscienteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoConsciente',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF1F8E9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/': (context) => const HomeScreen(),
        '/ecossistemas': (context) => const EcossistemasScreen(),
        '/simulador': (context) => const SimuladorScreen(),
        '/educativa': (context) => const EducativaScreen(),
        '/quiz': (context) => const QuizScreen(),
        '/creditos': (context) => const CreditosScreen(),
        '/animais': (context) => const AnimaisScreen(),
        '/plantas': (context) => const PlantasScreen(),
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/': (context) => const HomeScreen(),
      },
    );
  }
}