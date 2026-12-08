import 'package:flutter/material.dart';
import '../api.dart';
import 'mecanico_form_screen.dart';

class MecanicosScreen extends StatefulWidget {
  const MecanicosScreen({super.key});

  @override
  State<MecanicosScreen> createState() => _MecanicosScreenState();
}

class _MecanicosScreenState extends State<MecanicosScreen> {
  final api = Api();
  List<dynamic> datos = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargar();
  }

  void mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> cargar() async {
    try {
      final r = await api.listar('mecanicos');
      if (!mounted) return;
      setState(() {
        datos = r;
        cargando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => cargando = false);
      mensaje(textoError(e));
    }
  }

  Future<void> eliminar(int id) async {
    try {
      await api.eliminar('mecanicos', id);
      cargar();
    } catch (e) {
      mensaje(textoError(e));
    }
  }

  Future<void> confirmar(int id) async {
    final si = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar'),
        content: const Text('Seguro que desea eliminar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Si'),
          ),
        ],
      ),
    );
    if (si == true) eliminar(id);
  }

  Future<void> abrirFormulario(Map<String, dynamic>? item) async {
    final ok = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MecanicoFormScreen(item: item)),
    );
    if (ok == true) cargar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mecanicos')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(null),
        child: const Icon(Icons.add),
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: datos.length,
              itemBuilder: (context, i) {
                final x = datos[i];
                return Card(
                  child: InkWell(
                    onTap: () => abrirFormulario(x),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${x['nombre']}',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                Text('Especialidad: ${x['especialidad']}'),
                                Text('Tel: ${x['telefono']}'),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => confirmar(x['id']),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
