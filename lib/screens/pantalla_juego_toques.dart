// Importamos el timer y el mat
import 'dart:async';
import 'dart:math'; // Necesario para las posiciones aleatorias

import 'package:aplicacion_prueba/widgets/menu_lateral.dart';
import 'package:flutter/material.dart';

class PantallaJuegoToques extends StatefulWidget {
  const PantallaJuegoToques({super.key});

  @override
  State<PantallaJuegoToques> createState() => _PantallaJuegoToquesState();
}

class _PantallaJuegoToquesState extends State<PantallaJuegoToques> {
  int _puntos = 0;
  double _posX = 100;
  double _posY = 100;
  final double _tamanoImagen = 80.0;

  Timer? _timer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _moverImagenAleatoriamente();
      _iniciarTemporizador();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _iniciarTemporizador() {
    // Cancelamos el anterior si existía
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      // Si se acaba el tiempo y NO la ha pulsado:
      setState(() {
        _puntos -= 2; // Resta 2 puntos
        _moverImagenAleatoriamente();
      });
    });
  }

  // Calcula una posición X e Y que no se salga de los bordes de la pantalla
  void _moverImagenAleatoriamente() {
    final size = MediaQuery.of(context).size;
    // Restamos el tamaño de la imagen y un margen superior/inferior (AppBar y marcador)
    final double maxAncho = size.width - _tamanoImagen - 20;
    final double maxAlto = size.height - _tamanoImagen - 180;

    setState(() {
      _posX = _random.nextDouble() * (maxAncho > 0 ? maxAncho : 100) + 10;
      _posY = _random.nextDouble() * (maxAlto > 0 ? maxAlto : 100) + 10;
    });
  }

  // Acción cuando el jugador SÍ consigue pulsar la imagen a tiempo
  void _alPulsarImagen() {
    setState(() {
      // Suma 1 punto
      _puntos += 1;
      _moverImagenAleatoriamente();
    });
    // Reiniciamos el tiempo para que tenga otros 2 segundos completos para la siguiente
    _iniciarTemporizador();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuLateral(),
      appBar: AppBar(
        title: const Text('¡Atrapa la imagen!'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          // Marcador superior.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple.shade50,
            child: Column(
              children: [
                Text(
                  'Puntuación: $_puntos',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: _puntos >= 0 ? Colors.green[800] : Colors.red[800],
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Pulsa antes de 2s (+1 pt) | Si escapa (-2 pts)',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),

          // Zona de Juego.
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  left: _posX,
                  top: _posY,
                  child: GestureDetector(
                    onTap: _alPulsarImagen,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        'https://picsum.photos/id/237/200/200',
                        width: _tamanoImagen,
                        height: _tamanoImagen,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
