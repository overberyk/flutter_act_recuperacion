import  'dart:convert';

import 'package:http/http.dart' as http;

const baseUrl = 'https://api-act-recuperacion.onrender.com/';
const cabeceras = {'Content-Type': 'application/json'};

Future<List> listar(String ruta) async {
  final respuesta = await http.get(Uri.parse('$baseUrl/$ruta'));
  final json = jsonDecode(utf8.decode(respuesta.bodyBytes));
  return json['data'];
}

Future<Map> obtener(String ruta, int id) async {
  final respuesta = await http.get(Uri.parse('$baseUrl/$ruta/$id'));
  final json = jsonDecode(utf8.decode(respuesta.bodyBytes));
  return json['data'];
}

Future<String?> guardar(String ruta, Map datos, [int? id]) async {
  final cuerpo = jsonEncode(datos);
  final http.Response respuesta;
  if (id == null) {
    respuesta = await http.post(Uri.parse('$baseUrl/$ruta'), headers: cabeceras, body: cuerpo);
  } else {
    respuesta = await http.put(Uri.parse('$baseUrl/$ruta/$id'), headers: cabeceras, body: cuerpo);
  }
  return mensajeDeError(respuesta);
}

Future<String?> eliminar(String ruta, int id) async {
  final respuesta = await http.delete(Uri.parse('$baseUrl/$ruta/$id'));
  return mensajeDeError(respuesta);
}

String? mensajeDeError(http.Response respuesta) {
  if (respuesta.statusCode < 400) return null;
  return jsonDecode(utf8.decode(respuesta.bodyBytes))['mensaje'];
}
