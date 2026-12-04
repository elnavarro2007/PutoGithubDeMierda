// acordarse del mateApp
import 'package:baloncesto/providers/marcador_provider.dart';
import 'package:baloncesto/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(  
    ChangeNotifierProvider(
      create: (_) => MarcadorProvider(),
      child: const MyApp(),
    ),
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // acuerdate de quitar la tira del debug
      debugShowCheckedModeBanner: false,
      title: 'Baloncesto marcador',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
      ),
      home: const HomeScreen(),
    );
  }
}