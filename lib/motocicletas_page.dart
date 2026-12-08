import 'package:flutter/material.dart';

import 'api.dart';
import 'detalle_page.dart';
import 'moto_form_page.dart';

class MotocicletasPage extends StatefulWidget {
  const MotocicletasPage({super.key});

  @override
  State<MotocicletasPage> createState() => _MotocicletasPageState();
}

class _MotocicletasPageState extends State<MotocicletasPage> {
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
      lista = await listar('motocicletas');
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
            onTap: () => abrir(DetallePage(titulo: 'Motocicleta', ruta: 'motocicletas', id: item['id'])),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${item['placa']} · ${item['marca']} ${item['modelo']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text('Año: ${item['anio']}'), Text('Cliente: ${item['cliente_nombre']}')],
                  ),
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
      appBar: AppBar(title: const Text('Motocicletas')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrir(const MotoFormPage()),
        child: const Icon(Icons.add),
      ),
      body: contenido(),
    );
  }
}
