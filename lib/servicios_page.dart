import 'package:flutter/material.dart';

import 'api.dart';
import 'detalle_page.dart';

class ServiciosPage extends StatefulWidget {
  const ServiciosPage({super.key});

  @override
  State<ServiciosPage> createState() => _ServiciosPageState();
}

class _ServiciosPageState extends State<ServiciosPage> {
  List lista = [];
  bool cargando = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    cargar();
  }

  Future<void> cargar() async {
    try {
      lista = await listar('servicios');
    } catch (e) {
      error = 'No se pudo conectar con la API';
    }
    if (mounted) setState(() => cargando = false);
  }

  Future<void> abrir(Widget pagina) async {
    await Navigator.push(context, MaterialPageRoute(builder: (context) => pagina));
    cargar();
  }

  Widget contenido() {
    if (cargando) return const Center(child: CircularProgressIndicator());
    if (error != '') return Center(child: Text(error));
    return ListView.builder(
      itemCount: lista.length,
      itemBuilder: (context, i) {
        final item = lista[i];
        return Card(
          margin: const EdgeInsets.all(8),
          child: InkWell(
            onTap: () => abrir(DetallePage(titulo: 'Servicio', ruta: 'servicios', id: item['id'])),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['nombre'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(item['descripcion']),
                  Text('Precio: ${item['precio']}'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Servicios')),
      body: contenido(),
    );
  }
}
