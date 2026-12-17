import 'package:api_rest_2/model/personaje.dart';
import 'package:api_rest_2/services/car_api_service.dart';
import 'package:flutter/material.dart';

class SimpsonProvider extends ChangeNotifier {
  List<Personaje> listaPersonajes = [];
  SimpsonService simpsonService = SimpsonService();

  int pagina = 1;
  int totalPaginas = 1;

  // Carga la siguiente página (20 personajes) y la añade a la lista
  Future<void> getPersonajesData() async {
    if (pagina > totalPaginas) return;
    final response = await simpsonService.getPersonajes(pagina);
    listaPersonajes.addAll(response.results);
    totalPaginas = response.pages;
    pagina++;
    notifyListeners();
  }

  // Detalle de un personaje por su id
  Future<Personaje> getPersonajeDetalle(int id) {
    return simpsonService.getPersonaje(id);
  }
}