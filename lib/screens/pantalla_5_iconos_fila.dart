import 'package:aplicacion_prueba/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class Pantalla5IconosFila extends StatelessWidget {
  const Pantalla5IconosFila({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(title: const Text('5 Iconos Fila')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Icon(Icons.home, size: 40, color: Colors.indigo),
            Icon(Icons.star, size: 40, color: Colors.amber),
            Icon(Icons.favorite, size: 40, color: Colors.red),
            Icon(Icons.camera_alt, size: 40, color: Colors.teal),
            Icon(Icons.settings, size: 40, color: Colors.blueGrey),
          ],
        ),
      ),
    );
  }
}
