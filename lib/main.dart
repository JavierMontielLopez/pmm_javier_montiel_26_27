import 'package:aplicacion_prueba/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:aplicacion_prueba/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Primeras actividad Javier Montiel López',
      theme: AppTheme.tema, // <- aplicamos el tema
      home: const HomeScreen(),
    );
  }
}
