//Esta clase consumirá los endPoints de The Simpsons API
import 'dart:convert';

import 'package:api_rest_2/model/personaje.dart';
import 'package:http/http.dart' as http;

class SimpsonService {

  // Esta API es pública: no necesita host ni token
  final String _url = "https://thesimpsonsapi.com/api";

  // Lista de personajes de una página (la primera es la 1, 20 por página)
  Future<PersonajesResponse> getPersonajes(int pagina) async {
    var uri = Uri.parse("$_url/characters?page=$pagina");
    var response = await http.get(uri);
    if (response.statusCode == 200) {
      return PersonajesResponse.fromJson(
          json.decode(utf8.decode(response.bodyBytes)));
    } else {
      throw ('Se ha producido un error al realizar la petición de los personajes');
    }
  }

  // Detalle de un personaje por su id
  Future<Personaje> getPersonaje(int id) async {
    var uri = Uri.parse("$_url/characters/$id");
    var response = await http.get(uri);
    if (response.statusCode == 200) {
      return Personaje.fromJson(json.decode(utf8.decode(response.bodyBytes)));
    } else {
      throw ('Se ha producido un error al realizar la petición del personaje');
    }
  }
}