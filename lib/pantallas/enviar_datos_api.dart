

import 'package:flutter/material.dart';
import 'package:flutter_application_1/api/api_conexion.dart';

class EnviarDatosApi extends StatefulWidget{
  const EnviarDatosApi({super.key});

  @override
  State<EnviarDatosApi> createState() => _EnviarDatosApiState();
}

class _EnviarDatosApiState extends State<EnviarDatosApi> {
  final _formKey=GlobalKey<FormState>();
  final _nombreController=TextEditingController();
  final _numeroController=TextEditingController();
  final _srcController=TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _numeroController.dispose();
    _srcController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Enviar datos api'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _nombreController,
              decoration: InputDecoration(
                labelText: 'Nombre'
              ),
              validator: (value) =>
              value==null || value.isEmpty
              ? 'Nombre requerido'
              : null
            ),
            TextFormField(
              controller: _numeroController,
              decoration: InputDecoration(
                labelText: 'Numero'
              ),
              validator: (value) =>
              value==null || value.isEmpty
              ? 'Numero requerido'
              : null
            ),
            TextFormField(
              controller: _srcController,
              decoration: InputDecoration(
                labelText: 'imagen de la web'
              ),
              validator: (value) =>
              value==null || value.isEmpty
              ? 'url de la imagen requerida'
              : null
            ),


            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()){
                  ApiConexion.postJson({
                    "nombre":_nombreController.text,
                    "numero":_numeroController.text,
                    "src":_srcController.text,
                  });
                }
                
              },child: Text('Enviar'),
            )
          ],
        ),
      ),
    );
  }
}