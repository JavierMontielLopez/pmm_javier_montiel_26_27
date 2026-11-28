import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aplicacion_prueba/widgets/menu_lateral.dart';

class PantallaRetoCabecera extends StatelessWidget {
  const PantallaRetoCabecera({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(), // <- añadir
      body: Column(
        children: [
          Container(
            height: 130,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 102, 80, 164),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(50),
                bottomLeft: Radius.circular(50),
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xAA6EB1E6),
                  offset: Offset(9, 9),
                  blurRadius: 6,
                ),
              ],
            ),
            child: SafeArea(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Text(
                    'Soy una cabecera',
                    style: TextStyle(
                      fontSize: 38,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Botón hamburguesa a la izquierda
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Pantalla reto de cabecera.',
                textDirection: TextDirection.ltr,
                style: GoogleFonts.pacifico(fontSize: 32, color: Colors.indigo),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
