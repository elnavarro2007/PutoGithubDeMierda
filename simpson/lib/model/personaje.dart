// Modelo de un personaje de The Simpsons API
// https://thesimpsonsapi.com/api/characters

const String cdnUrl = 'https://cdn.thesimpsonsapi.com/500';

class Personaje {
  final int id;
  final String name;
  final int? age;
  final String? birthdate;
  final String? gender;
  final String? occupation;
  final String? portraitPath;
  final String? status;
  final String? description;
  final List<String> phrases;

  Personaje({
    required this.id,
    required this.name,
    this.age,
    this.birthdate,
    this.gender,
    this.occupation,
    this.portraitPath,
    this.status,
    this.description,
    this.phrases = const [],
  });

  /// URL completa de la imagen (la API solo devuelve "/character/1.webp")
  String get imageUrl {
    final path = portraitPath ?? '';
    if (path.startsWith('http')) return path;
    return '$cdnUrl$path';
  }

  factory Personaje.fromJson(Map<String, dynamic> json) => Personaje(
        id: json['id'],
        name: json['name'] ?? 'Sin nombre',
        age: json['age'] is int ? json['age'] : null,
        birthdate: json['birthdate'],
        gender: json['gender'],
        occupation: json['occupation'],
        portraitPath: json['portrait_path'],
        status: json['status'],
        description: json['description'],
        phrases: json['phrases'] == null
            ? []
            : List<String>.from(json['phrases'].map((x) => x.toString())),
      );
}

/// Respuesta paginada de /api/characters?page=N (20 personajes por página)
class PersonajesResponse {
  final int count;
  final int pages;
  final String? next;
  final List<Personaje> results;

  PersonajesResponse({
    required this.count,
    required this.pages,
    required this.next,
    required this.results,
  });

  factory PersonajesResponse.fromJson(Map<String, dynamic> json) =>
      PersonajesResponse(
        count: json['count'] ?? 0,
        pages: json['pages'] ?? 1,
        next: json['next'],
        results: List<Personaje>.from(
            json['results'].map((x) => Personaje.fromJson(x))),
      );
}
