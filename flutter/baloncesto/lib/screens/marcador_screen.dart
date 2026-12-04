import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/marcador_provider.dart';

class MarcadorScreen extends StatelessWidget {
  const MarcadorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<MarcadorProvider>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const Text('Local',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),

        // Fila del equipo local, llamo al widget que habia creado
        _filaPuntos(
          puntos: p.puntosLocal,
          onRestar: p.restarPuntoLocal,
          onSumar1: () => p.sumarPuntoLocal(1),
          onSumar2: () => p.sumarPuntoLocal(2),
        ),

        // Fila central: aqui me meto todo lo necesario para reinicar, la imagen y para pasar a la siguiente pantalla, aunque con
        // el navigator no es tan necesario
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: p.reinicio,
              child: const Icon(Icons.history),
            ),
            Image.asset('lib/image/basketball.png',width: 120,height: 120,),
            ElevatedButton(
              onPressed: () => p.cambiarPantalla(1),
              child: const Icon(Icons.chevron_right),
            ),
          ],
        ),

        // Fila del visitantre
        _filaPuntos(
          puntos: p.puntosVisitante,
          onRestar: p.restarPuntoVisitante,
          onSumar1: () => p.sumarPuntoVisitantel(1),
          onSumar2: () => p.sumarPuntoVisitantel(2),
        ),

        const Text('Visitante',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // ME creo un widget para sumar y restar para cada fila y ahorrarme codigo
  Widget _filaPuntos({
    // el constructor
    required int puntos,
    required VoidCallback onRestar,
    required VoidCallback onSumar1,
    required VoidCallback onSumar2,
  }) {
    // me devolvera una fila con los atributos estos para que quede todo mas organizado
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(onPressed: onRestar, child: const Text('-1')),
        Text('$puntos', style: const TextStyle(fontSize: 64)),
        Column(
          children: [
            ElevatedButton(onPressed: onSumar1, child: const Text('1+')),
            ElevatedButton(onPressed: onSumar2, child: const Text('2+')),
          ],
        ),
      ],
    );
  }
}