import 'dart:convert';
import 'package:http/http.dart' as http;
import 'config.dart';

String textoError(Object e) {
  final t = e.toString();
  if (t.startsWith('Exception: ')) return t.substring(11);
  return 'No se pudo conectar con el servidor';
}

class Api {
  final headers = {'Content-Type': 'application/json'};

  dynamic procesar(http.Response r) {
    final body = jsonDecode(utf8.decode(r.bodyBytes));
    if (r.statusCode >= 400) throw Exception(body['mensaje']);
    return body['data'];
  }

  Future<List<dynamic>> listar(String ruta) async {
    final r = await http.get(Uri.parse('$baseUrl/$ruta'));
    return procesar(r);
  }

  Future<void> crear(String ruta, Map<String, dynamic> datos) async {
    final r = await http.post(
      Uri.parse('$baseUrl/$ruta'),
      headers: headers,
      body: jsonEncode(datos),
    );
    procesar(r);
  }

  Future<void> actualizar(String ruta, int id, Map<String, dynamic> datos) async {
    final r = await http.put(
      Uri.parse('$baseUrl/$ruta/$id'),
      headers: headers,
      body: jsonEncode(datos),
    );
    procesar(r);
  }

  Future<void> eliminar(String ruta, int id) async {
    final r = await http.delete(Uri.parse('$baseUrl/$ruta/$id'));
    procesar(r);
  }
}
