import 'package:api_rest_2/providers/car_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final scrollController = ScrollController();
  bool cargando = false;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<SimpsonProvider>(context, listen: false);

    // Primeros 20 personajes
    provider.getPersonajesData();

    // Cuando falten ~300 píxeles para el final, cargamos los siguientes 20
    scrollController.addListener(() async {
      if (cargando) return;
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 300) {
        setState(() => cargando = true);
        try {
          await provider.getPersonajesData();
        } catch (e) {
          // si falla no avanzamos de página (pagina++ va después del await)
        }
        if (mounted) setState(() => cargando = false);
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Los Simpson'),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Consumer<SimpsonProvider>(
        builder: (context, value, child) {
          // Me aseguro que la lista no esté vacía
          if (value.listaPersonajes.isNotEmpty) {
            return GridView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.7,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: value.listaPersonajes.length + (cargando ? 3 : 0),
              itemBuilder: (context, index) {
                if (index >= value.listaPersonajes.length) {
                  return const Center(
                      child: CircularProgressIndicator.adaptive());
                }
                final personaje = value.listaPersonajes[index];
                return GestureDetector(
                  onTap: () => context.push('/detalle/${personaje.id}'),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Image.network(
                              personaje.imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.person, size: 50),
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          color: Colors.yellow,
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            personaje.name,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.black, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator.adaptive());
        },
      ),
    );
  }
}