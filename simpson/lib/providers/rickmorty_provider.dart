import 'package:api_rest_2/model/personaje.dart';
import 'package:api_rest_2/services/car_api_service.dart';
import 'package:flutter/material.dart';

class SimpsonProvider extends ChangeNotifier {

  final _service = SimpsonService();
  List<Personaje> personajes = [];
  int totalPaginas = 1; // se actualiza con lo que devuelve la API

  //////////////////////////////////////////////
  /// Obtenemos los personajes del provider
  /// pasándole el número de página
  //////////////////////////////////////////////
  Future<void> obtenerPersonajes(int pagina) async {
    if (pagina > totalPaginas) return;
    try {
      final response = await _service.getPersonajes(pagina);
      totalPaginas = response.pages;
      // Añado los 20 personajes a la lista
      personajes.addAll(response.results);
    } catch (e) {
      rethrow; // La pantalla se entera y no avanza de pagina
    }

    notifyListeners();
  }

  //////////////////////////////////////////////
  /// Obtenemos el detalle de un personaje
  /// pasándole su id
  //////////////////////////////////////////////
  Future<Personaje> obtenerDetalle(int id) {
    return _service.getPersonaje(id);
  }
}