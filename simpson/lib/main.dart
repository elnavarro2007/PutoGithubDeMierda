import 'package:api_rest_2/presentation/screens/screens.dart';
import 'package:api_rest_2/providers/simpson_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

void main() => runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => SimpsonProvider()),
    ],
    child: const MyApp()));

final GoRouter _router = GoRouter(routes: [
  GoRoute(
    path: '/',
    builder: (context, state) => const HomeScreen(),
    routes: [
      GoRoute(
        path: 'detalle/:id',
        builder: (context, state) =>
            DetailScreen(id: int.parse(state.pathParameters['id']!)),
      ),
    ],
  ),
]);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Simpson API',
      theme: ThemeData.light(),
      routerConfig: _router,
    );
  }
}
