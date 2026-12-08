import 'package:flutter/material.dart';
import '../api.dart';

class MecanicoFormScreen extends StatefulWidget {
  final Map<String, dynamic>? item;
  const MecanicoFormScreen({super.key, this.item});

  @override
  State<MecanicoFormScreen> createState() => _MecanicoFormScreenState();
}

class _MecanicoFormScreenState extends State<MecanicoFormScreen> {
  final api = Api();
  final nombre = TextEditingController();
  final telefono = TextEditingController();
  final especialidad = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      nombre.text = widget.item!['nombre'].toString();
      telefono.text = widget.item!['telefono'].toString();
      especialidad.text = widget.item!['especialidad'].toString();
    }
  }

  void mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> guardar() async {
    if (nombre.text.trim().isEmpty || telefono.text.trim().isEmpty || especialidad.text.trim().isEmpty) {
      mensaje('Complete todos los campos');
      return;
    }

    final datos = {
      'nombre': nombre.text.trim(),
      'telefono': telefono.text.trim(),
      'especialidad': especialidad.text.trim(),
    };
    try {
      if (widget.item == null) {
        await api.crear('mecanicos', datos);
      } else {
        await api.actualizar('mecanicos', widget.item!['id'], datos);
      }
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      mensaje(textoError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item == null ? 'Nuevo Mecanico' : 'Editar Mecanico')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nombre,
                decoration: InputDecoration(labelText: 'Nombre'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: telefono,
                decoration: InputDecoration(labelText: 'Telefono'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: especialidad,
                decoration: InputDecoration(labelText: 'Especialidad'),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: guardar, child: const Text('Guardar')),
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
