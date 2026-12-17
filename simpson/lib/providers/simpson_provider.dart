import 'dart:convert';

import 'package:api_rest_2/model/personaje.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SimpsonProvider extends ChangeNotifier {
  static const _host = 'thesimpsonsapi.com';

  final List<Personaje> personajes = [];
  int _pagina = 0; // última página cargada
  int _totalPaginas = 1;
  bool cargando = false;
  String? error;

  bool get hayMas => _pagina < _totalPaginas;

  /// Carga la siguiente página (20 personajes) y la añade a la lista.
  /// La primera llamada carga la página 1; el scroll infinito carga el resto.
  Future<void> cargarSiguientePagina() async {
    if (cargando || !hayMas) return;
    cargando = true;
    error = null;
    notifyListeners();

    try {
      final result = await http.get(
        Uri.https(_host, '/api/characters', {'page': '${_pagina + 1}'}),
      );
      if (result.statusCode != 200) {
        throw Exception('Error ${result.statusCode}');
      }
      final response =
          PersonajesResponse.fromJson(json.decode(utf8.decode(result.bodyBytes)));
      personajes.addAll(response.results);
      _totalPaginas = response.pages;
      _pagina++;
    } catch (e) {
      error = 'No se pudieron cargar los personajes';
    }

    cargando = false;
    notifyListeners();
  }

  /// Pide a la API los datos completos de un personaje por su id.
  Future<Personaje> obtenerDetalle(int id) async {
    final result = await http.get(Uri.https(_host, '/api/characters/$id'));
    if (result.statusCode != 200) {
      throw Exception('Error ${result.statusCode}');
    }
    final body = json.decode(utf8.decode(result.bodyBytes));
    // Por si la API envuelve el personaje en una clave "character"
    final data = body is Map<String, dynamic> && body['character'] != null
        ? body['character']
        : body;
    return Personaje.fromJson(data);
  }
}
