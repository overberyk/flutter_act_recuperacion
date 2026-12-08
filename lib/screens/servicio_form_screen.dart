import 'package:flutter/material.dart';
import '../api.dart';

class ServicioFormScreen extends StatefulWidget {
  final Map<String, dynamic>? item;
  const ServicioFormScreen({super.key, this.item});

  @override
  State<ServicioFormScreen> createState() => _ServicioFormScreenState();
}

class _ServicioFormScreenState extends State<ServicioFormScreen> {
  final api = Api();
  final nombre = TextEditingController();
  final descripcion = TextEditingController();
  final precio = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      nombre.text = widget.item!['nombre'].toString();
      descripcion.text = widget.item!['descripcion'].toString();
      precio.text = widget.item!['precio'].toString();
    }
  }

  void mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> guardar() async {
    if (nombre.text.trim().isEmpty || descripcion.text.trim().isEmpty || precio.text.trim().isEmpty) {
      mensaje('Complete todos los campos');
      return;
    }
    if (double.tryParse(precio.text.trim()) == null) {
      mensaje('Precio debe ser un numero');
      return;
    }
    final datos = {
      'nombre': nombre.text.trim(),
      'descripcion': descripcion.text.trim(),
      'precio': double.parse(precio.text.trim()),
    };
    try {
      if (widget.item == null) {
        await api.crear('servicios', datos);
      } else {
        await api.actualizar('servicios', widget.item!['id'], datos);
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
      appBar: AppBar(title: Text(widget.item == null ? 'Nuevo Servicio' : 'Editar Servicio')),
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
                controller: descripcion,
                decoration: InputDecoration(labelText: 'Descripcion'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: precio,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Precio'),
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
