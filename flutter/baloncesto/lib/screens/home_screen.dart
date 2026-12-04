import 'package:baloncesto/providers/marcador_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'marcador_screen.dart';
import 'resultado_screen.dart';

// la clase para poder pasar de una pagina a otra con el navigator
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarcadorProvider>();

    const pantallas = [MarcadorScreen(), ResultadoScreen()];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Marcador'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: pantallas[provider.indiceTabla],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: provider.indiceTabla,
        onTap: (i) => context.read<MarcadorProvider>().cambiarPantalla(i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.sports_basketball), label: 'Marcador'),
          BottomNavigationBarItem(
              icon: Icon(Icons.emoji_events), label: 'Resultado'),
        ],
      ),
    );
  }
}