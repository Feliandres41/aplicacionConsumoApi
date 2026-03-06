import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/modelos.dart';
import 'package:flutter_application_1/pantallas/enviar_datos_api.dart';
import 'package:flutter_application_1/pantallas/pantalla_api.dart';
import 'package:flutter_application_1/pantallas/pantalla_api_imagenes.dart';
import 'package:flutter_application_1/pantallas/pantalla_inicial.dart';

class RutasBarril {
  static String rutaInicial = '/';
  static final  recorrer = <Modelos>[
    Modelos(
      ruta: '/', 
      nombre: 'pantalla inicial', 
      pantalla: PantallaInicial()
    ),
    Modelos(
      ruta: '/api', 
      nombre: 'Pantalla Api', 
      pantalla: PantallaApi()
    ),
    Modelos(
      ruta: '/api-imagenes', 
      nombre: 'Pantalla Api imagenes', 
      pantalla: PantallaApiImagenes()
    ),
    Modelos(
      ruta: '/postApi', 
      nombre: 'Pantalla post de api', 
      pantalla: EnviarDatosApi()
    ),
  ];
  static Map<String, WidgetBuilder> rutasPrevias() {
    Map<String, WidgetBuilder> recorre = {};
    for (final i in recorrer) {
      recorre[i.ruta] = (context) => i.pantalla;
    }
    return recorre;
  }
}
