import 'package:flutter/material.dart';

import 'api.dart';
import 'moto_form_page.dart';

class DetallePage extends StatefulWidget {
  final String titulo;
  final String ruta;
  final int id;

  const DetallePage({super.key, required this.titulo, required this.ruta, required this.id});

  @override
  State<DetallePage> createState() => _DetallePageState();
}

class _DetallePageState extends State<DetallePage> {
  Map datos = {};
  bool cargando = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    cargar();
  }

  Future<void> cargar() async {
    try {
      datos = await obtener(widget.ruta, widget.id);
    } catch (e) {
      error = 'No se pudo conectar con la API';
    }
    if (mounted) setState(() => cargando = false);
  }

  Future<void> borrar() async {
    final mensaje = await eliminar(widget.ruta, widget.id);
    if (!mounted) return;
    if (mensaje != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
      return;
    }
    Navigator.pop(context);
  }

  Future<void> editar() async {
    await Navigator.push(context, MaterialPageRoute(builder: (context) => MotoFormPage(datos: datos)));
    if (mounted) Navigator.pop(context);
  }

  Widget contenido() {
    if (cargando) return const Center(child: CircularProgressIndicator());
    if (error != '') return Center(child: Text(error));
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final dato in datos.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${dato.key}: ', style: const TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text('${dato.value}')),
                ],
              ),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (widget.ruta == 'motocicletas')
                Expanded(child: ElevatedButton(onPressed: editar, child: const Text('Editar'))),
              if (widget.ruta == 'motocicletas') const SizedBox(width: 12),
              Expanded(child: OutlinedButton(onPressed: borrar, child: const Text('Eliminar'))),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalle: ${widget.titulo}')),
      body: contenido(),
    );
  }
}
