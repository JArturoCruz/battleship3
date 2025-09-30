
import 'package:battleship3/nombre.dart';
import 'package:test/test.dart';

void main() {
  group('Pruebas de la clase Nombre', () {

    test('Debe crear un objeto Nombre si el input es válido', () {
      const nombreValido = 'UsuarioValido123';
      final nombre = Nombre(nombreValido);
      expect(nombre.valor, equals(nombreValido));
    });

    test('Debe aceptar nombres con la longitud mínima exacta (5)', () {
      expect(() => Nombre('Ana01'), returnsNormally);
    });

    test('Debe aceptar nombres con la longitud máxima exacta (30)', () {
      const nombreLargo = 'EsteNombreTiene30CaracteresOk';
      expect(() => Nombre(nombreLargo), returnsNormally);
      expect(Nombre(nombreLargo).valor, equals(nombreLargo));
    });

    test('Debe lanzar ErrorLongitudMinima si el input es muy corto', () {
      expect(() => Nombre('Ana'), throwsA(isA<ErrorLongitudMinima>()));
    });
    test('Debe lanzar ErrorLongitudMaxima si el input es muy largo', () {
      const nombreMuyLargo = 'EsteEsUnNombreExtremadamenteLargoQueSuperaLosTreintaCaracteres';
      expect(() => Nombre(nombreMuyLargo), throwsA(isA<ErrorLongitudMaxima>()));
    });

    test('Debe lanzar ErrorCaracterInvalido si contiene espacios', () {
      expect(() => Nombre('Juan Perez'), throwsA(isA<ErrorCaracterInvalido>()));
    });

    test('Debe lanzar ErrorCaracterInvalido si contiene símbolos', () {
      expect(() => Nombre('Usuario!'), throwsA(isA<ErrorCaracterInvalido>()));
      expect(() => Nombre('User-Name'), throwsA(isA<ErrorCaracterInvalido>()));
      expect(() => Nombre('Gamer@1'), throwsA(isA<ErrorCaracterInvalido>()));
    });
    
    test('Debe lanzar ErrorCaracterInvalido si contiene acentos o diéresis', () {
      expect(() => Nombre('JoséLuis'), throwsA(isA<ErrorCaracterInvalido>()));
      expect(() => Nombre('Pingüino'), throwsA(isA<ErrorCaracterInvalido>()));
    });

    test('Debe lanzar ErrorCaracterInvalido si inicia con un número', () {
      expect(() => Nombre('12345'), throwsA(isA<ErrorCaracterInvalido>()));
      expect(() => Nombre('9jugador'), throwsA(isA<ErrorCaracterInvalido>()));
    });

  });
}