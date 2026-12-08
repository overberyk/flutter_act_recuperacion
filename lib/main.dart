import 'package:flutter/material.dart';
import 'screens/clientes_screen.dart';
import 'screens/motocicletas_screen.dart';
import 'screens/mecanicos_screen.dart';
import 'screens/servicios_screen.dart';
import 'screens/repuestos_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taller de Motos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  void ir(BuildContext context, Widget pantalla) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => pantalla));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Taller de Motos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => ir(context, const ClientesScreen()),
              child: const Text('Clientes'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => ir(context, const MotocicletasScreen()),
              child: const Text('Motocicletas'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => ir(context, const MecanicosScreen()),
              child: const Text('Mecanicos'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => ir(context, const ServiciosScreen()),
              child: const Text('Servicios'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => ir(context, const RepuestosScreen()),
              child: const Text('Repuestos'),
            ),
          ],
        ),
      ),
    );
  }
}
