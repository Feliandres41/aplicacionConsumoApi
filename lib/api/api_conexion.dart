import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiConexion {
  static final String host="http://10.4.58.104:8000/api/contactos";
  static Color estadoColor = Colors.red;
  static Future<List<Map<String, dynamic>>> apiConexion() async {
    final url = Uri.parse(host);
    try {
      final respuesta = await http.get(url);
      if (respuesta.statusCode == 200) {
        print(respuesta.body);
        final List<dynamic> datos = jsonDecode(respuesta.body);
        estadoColor = Colors.green;
        return datos.cast<Map<String, dynamic>>();
      } else {
        estadoColor = Colors.red;
        return [
          {"mensaje": "error"},
        ];
      }
    } catch (e) {
      estadoColor = Colors.red;
      return [
        {"mensaje": "error"},
      ];
    }
  }

  static Future<void> postJson(Map<String, dynamic> contacts) async{
    final url=Uri.parse(host);
    final myResponse=await http.post(
      url,
      headers: {"Content-Type":"application/json"},
      body:jsonEncode(contacts)
    );
  }
}
