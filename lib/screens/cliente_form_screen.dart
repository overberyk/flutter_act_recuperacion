import 'package:flutter/material.dart';
import '../api.dart';

class ClienteFormScreen extends StatefulWidget {
  final Map<String, dynamic>? item;
  const ClienteFormScreen({super.key, this.item});

  @override
  State<ClienteFormScreen> createState() => _ClienteFormScreenState();
}

class _ClienteFormScreenState extends State<ClienteFormScreen> {
  final api = Api();
  final nombre = TextEditingController();
  final telefono = TextEditingController();
  final correo = TextEditingController();
  final direccion = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      nombre.text = widget.item!['nombre'].toString();
      telefono.text = widget.item!['telefono'].toString();
      correo.text = widget.item!['correo'].toString();
      direccion.text = widget.item!['direccion'].toString();
    }
  }

  void mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> guardar() async {
    if (nombre.text.trim().isEmpty || telefono.text.trim().isEmpty || correo.text.trim().isEmpty || direccion.text.trim().isEmpty) {
      mensaje('Complete todos los campos');
      return;
    }

    final datos = {
      'nombre': nombre.text.trim(),
      'telefono': telefono.text.trim(),
      'correo': correo.text.trim(),
      'direccion': direccion.text.trim(),
    };
    try {
      if (widget.item == null) {
        await api.crear('clientes', datos);
      } else {
        await api.actualizar('clientes', widget.item!['id'], datos);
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
      appBar: AppBar(title: Text(widget.item == null ? 'Nuevo Cliente' : 'Editar Cliente')),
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
                controller: correo,
                decoration: InputDecoration(labelText: 'Correo'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: direccion,
                decoration: InputDecoration(labelText: 'Direccion'),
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
