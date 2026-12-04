import 'dart:async';
import 'dart:math';

import 'package:aplicacion_prueba/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class PantallaColoresAleatorios extends StatefulWidget {
  const PantallaColoresAleatorios({super.key});

  @override
  State<PantallaColoresAleatorios> createState() =>
      _PantallaColoresAleatoriosState();
}

class _PantallaColoresAleatoriosState extends State<PantallaColoresAleatorios> {
  int points = 0;
  late String randomName;
  late Color randomColor;

  // Guardamos el Timer para poder apagarlo al salir
  Timer? _timer;
  // Evitamos que sumen puntos infinitos pulsando muchas veces seguidas
  bool _yaPulsado = false;
  // Una sola instancia de Random
  final Random _random = Random();

  final List<String> colorNames = ['azul', 'verde', 'naranja'];
  final List<Color> colorHex = [
    const Color(0xFF0000FF),
    const Color(0xFF00FF00),
    const Color(0xFFFF914D),
  ];

  @override
  void initState() {
    super.initState();
    getRandomColor();
    getRandomName();
    iniciarTimer();
  }

  // Cancelamos el Timer al cerrar la pantalla
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void iniciarTimer() {
    // 1500ms (1.5 segundos) da margen humano para reaccionar
    _timer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (mounted) {
        setState(() {
          getRandomColor();
          getRandomName();
          // Permitimos pulsar en el nuevo turno
          _yaPulsado = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuLateral(),
      appBar: AppBar(
        title: const Text(
          'Juego de Colores',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Text(
                'Puntos: $points',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '¡Pulsa solo si el color y el texto coinciden!',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            ],
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                onGiftTap(randomName, randomColor);
              },
              child: Column(
                children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: randomColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    randomName,
                    style: TextStyle(
                      color: randomColor,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void getRandomColor() {
    int randomNumber = _random.nextInt(colorHex.length);
    randomColor = colorHex[randomNumber];
  }

  void getRandomName() {
    int randomNumber = _random.nextInt(colorNames.length);
    randomName = colorNames[randomNumber];
  }

  String hexToStringConverter(Color hexColor) {
    if (hexColor == const Color(0xFF0000FF)) {
      return 'azul';
    } else if (hexColor == const Color(0xFF00FF00)) {
      return 'verde';
    } else {
      return 'naranja';
    }
  }

  void onGiftTap(String name, Color color) {
    // Si ya ha pulsado en este turno, ignoramos toques extra
    if (_yaPulsado) return;

    var colorToString = hexToStringConverter(color);
    setState(() {
      _yaPulsado = true;
      if (name == colorToString) {
        points++;
      } else {
        points--;
      }
    });
  }
}
