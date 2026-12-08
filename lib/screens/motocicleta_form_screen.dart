import 'package:flutter/material.dart';
import '../api.dart';

class MotocicletaFormScreen extends StatefulWidget {
  final Map<String, dynamic>? item;
  const MotocicletaFormScreen({super.key, this.item});

  @override
  State<MotocicletaFormScreen> createState() => _MotocicletaFormScreenState();
}

class _MotocicletaFormScreenState extends State<MotocicletaFormScreen> {
  final api = Api();
  final placa = TextEditingController();
  final marca = TextEditingController();
  final modelo = TextEditingController();
  final anio = TextEditingController();
  List<dynamic> clientes = [];
  int? clienteId;

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      placa.text = widget.item!['placa'].toString();
      marca.text = widget.item!['marca'].toString();
      modelo.text = widget.item!['modelo'].toString();
      anio.text = widget.item!['anio'].toString();
      clienteId = widget.item!['cliente_id'];
    }
    cargarClientes();
  }

  void mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> cargarClientes() async {
    try {
      final r = await api.listar('clientes');
      if (!mounted) return;
      setState(() => clientes = r);
    } catch (e) {
      mensaje(textoError(e));
    }
  }

  Future<void> guardar() async {
    if (placa.text.trim().isEmpty || marca.text.trim().isEmpty || modelo.text.trim().isEmpty || anio.text.trim().isEmpty || clienteId == null) {
      mensaje('Complete todos los campos');
      return;
    }
    if (int.tryParse(anio.text.trim()) == null) {
      mensaje('Anio debe ser un numero');
      return;
    }
    final datos = {
      'placa': placa.text.trim(),
      'marca': marca.text.trim(),
      'modelo': modelo.text.trim(),
      'anio': int.parse(anio.text.trim()),
      'cliente_id': clienteId,
    };
    try {
      if (widget.item == null) {
        await api.crear('motocicletas', datos);
      } else {
        await api.actualizar('motocicletas', widget.item!['id'], datos);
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
      appBar: AppBar(title: Text(widget.item == null ? 'Nuevo Motocicleta' : 'Editar Motocicleta')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: placa,
                decoration: InputDecoration(labelText: 'Placa'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: marca,
                decoration: InputDecoration(labelText: 'Marca'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: modelo,
                decoration: InputDecoration(labelText: 'Modelo'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: anio,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Anio'),
              ),
              const SizedBox(height: 12),
              DropdownButton<int>(
                isExpanded: true,
                hint: const Text('Seleccione un cliente'),
                value: clientes.any((c) => c['id'] == clienteId) ? clienteId : null,
                items: clientes
                    .map<DropdownMenuItem<int>>(
                      (c) => DropdownMenuItem<int>(value: c['id'], child: Text(c['nombre'])),
                    )
                    .toList(),
                onChanged: (v) => setState(() => clienteId = v),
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
