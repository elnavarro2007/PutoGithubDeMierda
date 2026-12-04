import 'package:baloncesto/providers/marcador_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResultadoScreen extends StatelessWidget {
  const ResultadoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // me impoto los valores de MArcador provider para imprimirlos despues
    final p = context.watch<MarcadorProvider>();
    
    return Center(
      child: Column(
        // para centrar las cosas
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Local - Visitante ", style: TextStyle(fontSize: 30),),
          const SizedBox(height: 50,),
          // aqui pongo el texto de las variables que he importado con el p
          Text('${p.puntosLocal} - ${p.puntosVisitante} ', style: TextStyle(fontSize: 70),),
          Text(p.mensajeGanador, style: TextStyle(fontSize: 30),)
        ],
      ),
    );
  }
}