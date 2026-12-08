import 'package:flutter/material.dart';

import 'clientes_page.dart';
import 'mecanicos_page.dart';
import 'motocicletas_page.dart';
import 'repuestos_page.dart';
import 'servicios_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taller de Motos',
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget boton(BuildContext context, String texto, Widget pagina) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => pagina));
          },
          child: Text(texto, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Taller de Motos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            boton(context, 'Clientes', const ClientesPage()),
            boton(context, 'Motocicletas', const MotocicletasPage()),
            boton(context, 'Mecánicos', const MecanicosPage()),
            boton(context, 'Servicios', const ServiciosPage()),
            boton(context, 'Repuestos', const RepuestosPage()),
          ],
        ),
      ),
    );
  }
}
