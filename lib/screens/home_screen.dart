import 'package:flutter/material.dart';
import 'package:aplicacion_prueba/widgets/menu_lateral.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla Inicio')),
      drawer: const MenuLateral(),
      body: Center(
        child: Text(
          'Pantalla de inicio',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
    );
  }
}
