import 'package:api_rest_2/model/personaje.dart';
import 'package:api_rest_2/providers/simpson_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatefulWidget {
  final int id;

  const DetailScreen({super.key, required this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<Personaje> futuroPersonaje;

  @override
  void initState() {
    super.initState();
    // Pedimos a la API la información del personaje pulsado
    futuroPersonaje = Provider.of<SimpsonProvider>(context, listen: false)
        .obtenerDetalle(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle'),
        backgroundColor: Colors.yellow,
      ),
      body: FutureBuilder<Personaje>(
        future: futuroPersonaje,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return const Center(child: Text('No se pudo cargar el personaje'));
          }
          final p = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SizedBox(
                height: 250,
                child: Image.network(
                  p.imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.person, size: 100),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                p.name,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 30),
              _dato('Ocupación', p.occupation),
              _dato('Edad', p.age?.toString()),
              _dato('Nacimiento', p.birthdate),
              _dato('Género', p.gender),
              _dato('Estado', p.status),
              if (p.description != null && p.description!.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Text('Descripción',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(p.description!),
              ],
              if (p.phrases.isNotEmpty) ...[
                const SizedBox(height: 16),
                const Text('Frases',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                ...p.phrases.take(10).map((f) => Text('• $f')),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _dato(String titulo, String? valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text('$titulo:',
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: Text(valor == null || valor.isEmpty ? '-' : valor)),
        ],
      ),
    );
  }
}
