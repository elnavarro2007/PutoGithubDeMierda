import 'package:api_rest_2/model/personaje.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Personaje.fromJson construye la URL de la imagen', () {
    final p = Personaje.fromJson({
      'id': 1,
      'name': 'Homer Simpson',
      'portrait_path': '/character/1.webp',
      'phrases': ['Doh!'],
    });
    expect(p.name, 'Homer Simpson');
    expect(p.imageUrl, 'https://cdn.thesimpsonsapi.com/500/character/1.webp');
  });
}
