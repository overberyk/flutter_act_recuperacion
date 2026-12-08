import 'package:flutter/material.dart';

import 'api.dart';
import 'detalle_page.dart';

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});

  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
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
      lista = await listar('clientes');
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
            onTap: () => abrir(DetallePage(titulo: 'Cliente', ruta: 'clientes', id: item['id'])),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['nombre'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Teléfono: ${item['telefono']}'),
                  Text('Correo: ${item['correo']}'),
                  Text('Dirección: ${item['direccion']}'),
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
      appBar: AppBar(title: const Text('Clientes')),
      body: contenido(),
    );
  }
}
