import 'package:flutter/material.dart';

import 'api.dart';

class MotoFormPage extends StatefulWidget {
  final Map? datos;

  const MotoFormPage({super.key, this.datos});

  @override
  State<MotoFormPage> createState() => _MotoFormPageState();
}

class _MotoFormPageState extends State<MotoFormPage> {
  final placa = TextEditingController();
  final marca = TextEditingController();
  final modelo = TextEditingController();
  final anio = TextEditingController();
  final clienteId = TextEditingController();

  @override
  void initState() {
    super.initState();
    final d = widget.datos;
    if (d != null) {
      placa.text = d['placa'];
      marca.text = d['marca'];
      modelo.text = d['modelo'];
      anio.text = '${d['anio']}';
      clienteId.text = '${d['cliente_id']}';
    }
  }

  void mostrar(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  Future<void> guardarMoto() async {
    final anioNumero = int.tryParse(anio.text.trim());
    final clienteNumero = int.tryParse(clienteId.text.trim());
    if (placa.text.isEmpty || marca.text.isEmpty || modelo.text.isEmpty) {
      mostrar('Completa placa, marca y modelo');
      return;
    }
    if (anioNumero == null || clienteNumero == null) {
      mostrar('El año y el ID del cliente deben ser números');
      return;
    }
    final datos = {
      'placa': placa.text.trim(),
      'marca': marca.text.trim(),
      'modelo': modelo.text.trim(),
      'anio': anioNumero,
      'cliente_id': clienteNumero,
    };
    final error = await guardar('motocicletas', datos, widget.datos?['id']);
    if (!mounted) return;
    if (error != null) {
      mostrar(error);
      return;
    }
    Navigator.pop(context);
  }

  Widget campo(TextEditingController controlador, String etiqueta, {bool numero = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controlador,
        keyboardType: numero ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: etiqueta, border: const OutlineInputBorder()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nueva = widget.datos == null;
    return Scaffold(
      appBar: AppBar(title: Text(nueva ? 'Registrar motocicleta' : 'Actualizar motocicleta')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            campo(placa, 'Placa'),
            campo(marca, 'Marca'),
            campo(modelo, 'Modelo'),
            campo(anio, 'Año', numero: true),
            campo(clienteId, 'ID del cliente', numero: true),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(onPressed: guardarMoto, child: const Text('Guardar')),
            ),
          ],
        ),
      ),
    );
  }
}
