


import 'package:flutter/material.dart';
import 'package:flutter_application_1/api/api_conexion.dart';

class PantallaApiImagenes extends StatelessWidget{
  const PantallaApiImagenes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Imagenes de la api',style: TextStyle(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 100, 98, 98),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: FutureBuilder(
          future: ApiConexion.apiConexion(),
          builder: (context, contactos) {
            if (contactos.connectionState == ConnectionState.waiting) {
               return const CircularProgressIndicator(); 
               }
            return ListView.separated(
            itemBuilder: (context, index) => ListTile(
            title: 
            contactos.data![index]['src'] !=null
            ? Image.network( contactos.data![index]['src'],
                            width: 250,
                            height: 200,
                            fit: BoxFit.scaleDown,)
            : 
            Image.network('https://i.pinimg.com/originals/6e/e2/3d/6ee23da15b437dd6cc229c45a73afb9d.gif',
                            width: 250,
                            height: 200,
                            fit: BoxFit.scaleDown,
                          ),
            ),
              // contactos.data![index]['src'],
              //                     width: 250,
              //                     height: 200,
              //                     fit: BoxFit.scaleDown,),
              

            separatorBuilder: (_, _) => Divider(),
            itemCount: contactos.data!.length,
          );
          }
        ),
      ),
    );
  }
}