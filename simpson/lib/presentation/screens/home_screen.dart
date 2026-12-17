import 'package:api_rest_2/providers/simpson_provider.dart';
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

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<SimpsonProvider>(context, listen: false);

    // Primera página (20 personajes), después de construir el primer frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.cargarSiguientePagina();
    });

    // Cuando nos acercamos al final de la lista, cargamos más personajes
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 300) {
        provider.cargarSiguientePagina();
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
    final provider = Provider.of<SimpsonProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Los Simpson'),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Builder(builder: (context) {
        if (provider.personajes.isEmpty) {
          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(provider.error!),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: provider.cargarSiguientePagina,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        return _ListaPersonajes(
          controller: scrollController,
          provider: provider,
        );
      }),
    );
  }
}

class _ListaPersonajes extends StatelessWidget {
  final ScrollController controller;
  final SimpsonProvider provider;

  const _ListaPersonajes({required this.controller, required this.provider});

  @override
  Widget build(BuildContext context) {
    final total = provider.personajes.length;
    // Si estamos cargando más, añadimos 3 huecos con un spinner
    final extra = provider.cargando ? 3 : 0;

    return GridView.builder(
      controller: controller,
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: total + extra,
      itemBuilder: (context, index) {
        if (index >= total) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        final personaje = provider.personajes[index];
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
                      loadingBuilder: (context, child, progress) =>
                          progress == null
                              ? child
                              : const Center(
                                  child: CircularProgressIndicator.adaptive()),
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: Colors.yellow,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                  child: Text(
                    personaje.name,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
