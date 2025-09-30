import 'package:battleship3/battleship3.dart';
import 'package:battleship3/elemento.dart';
import 'package:battleship3/flotilla.dart';
import 'package:battleship3/jugador.dart';
import 'package:battleship3/nombre.dart';
import 'package:battleship3/partida.dart';
import 'package:battleship3/punto.dart';
import 'package:test/test.dart';

void main() {
  group('Pruebas de Punto', () {
    test('La distancia entre (0,0) y (3,4) debe ser 5', () {
      final p1 = Punto(0, 0);
      final p2 = Punto(3, 4);
      expect(p1.distanciaA(p2), 5.0);
    });

    test('La distancia absoluta entre (2,2) y (3,3) debe ser 1 (diagonal)', () {
      final p1 = Punto(2, 2);
      final p2 = Punto(3, 3);
      expect(p1.distanciaAbsolutaA(p2), 1);
    });
  });

  group('Pruebas de Elemento', () {
    test('Un elemento de tamaño 3 hacia el este debe ocupar 3 posiciones', () {
      final elemento = Elemento(Punto(1, 1), 3, 'derecha');
      final posicionesEsperadas = [Punto(1, 1), Punto(2, 1), Punto(3, 1)];
      expect(elemento.posiciones, equals(posicionesEsperadas));
    });

    test('Un elemento de tamaño 2 hacia el norte debe ocupar 2 posiciones', () {
      final elemento = Elemento(Punto(5, 5), 2, 'arriba');
      final posicionesEsperadas = [Punto(5, 5), Punto(5, 4)];
      expect(elemento.posiciones, equals(posicionesEsperadas));
    });
  });

  group('Pruebas de Posicionamiento de Flotilla', () {
    late Flotilla flotilla;

    setUp(() {
      flotilla = Flotilla();
    });

    test('Se puede agregar un barco a una flotilla vacía', () {
      final resultado = flotilla.agregarBarco('submarino', Punto(0, 0), 'abajo');
      expect(resultado, isTrue);
      expect(flotilla.barcos.length, 1);
      expect(flotilla.barcos.first.nombre, 'submarino');
    });

    test('No se puede agregar un barco que se superpone con otro', () {
      flotilla.agregarBarco('portaviones', Punto(2, 2), 'derecha');
      final resultado = flotilla.agregarBarco('lancha', Punto(3, 2), 'abajo');
      expect(resultado, isFalse);
      expect(flotilla.barcos.length, 1);
    });

    test('No se puede agregar un barco justo al lado de otro (horizontal)', () {
      flotilla.agregarBarco('crucero', Punto(1, 1), 'derecha');
      final resultado = flotilla.agregarBarco('bote', Punto(5, 1), 'arriba');
      expect(resultado, isFalse);
    });
    
    test('No se puede agregar un barco justo al lado de otro (vertical)', () {
      flotilla.agregarBarco('crucero', Punto(1, 1), 'abajo');
      final resultado = flotilla.agregarBarco('bote', Punto(1, 5), 'derecha');
      expect(resultado, isFalse);
    });

    test('No se puede agregar un barco en diagonal a otro', () {
      flotilla.agregarBarco('submarino', Punto(3, 3), 'izquierda');
      final resultado = flotilla.agregarBarco('lancha', Punto(4, 4), 'abajo');
      expect(resultado, isFalse);
    });

    test('Se puede agregar un barco en una posición válida y separada', () {
      flotilla.agregarBarco('submarino', Punto(0, 0), 'derecha');
      final resultado = flotilla.agregarBarco('lancha', Punto(4, 0), 'abajo');
      expect(resultado, isTrue);
      expect(flotilla.barcos.length, 2);
    });

    test('No se puede colocar un barco que se sale por la derecha (X >= 10)', () {
    final resultado = flotilla.agregarBarco('portaviones', Punto(6, 0), 'derecha');
    expect(resultado, isFalse, reason: 'El barco no debe poder colocarse si excede x=9.');
    expect(flotilla.barcos.isEmpty, isTrue, reason: 'La flotilla debe seguir vacía si la operación falla.');
  });

  test('No se puede colocar un barco que se sale por abajo (Y >= 10)', () {
    final resultado = flotilla.agregarBarco('crucero', Punto(0, 7), 'abajo');
    expect(resultado, isFalse, reason: 'El barco no debe poder colocarse si excede y=9.');
  });

  test('No se puede colocar un barco que se sale por la izquierda (X < 0)', () {
    final resultado = flotilla.agregarBarco('lancha', Punto(0, 0), 'izquierda');
    expect(resultado, isFalse, reason: 'El barco no debe poder colocarse si tiene coordenadas x negativas.');
  });

  test('No se puede colocar un barco que se sale por arriba (Y < 0)', () {
    final resultado = flotilla.agregarBarco('submarino', Punto(5, 1), 'arriba');
    expect(resultado, isFalse, reason: 'El barco no debe poder colocarse si tiene coordenadas y negativas.');
  });

  test('Se puede colocar un barco correctamente justo en el borde del tablero', () {
    final resultado = flotilla.agregarBarco('portaviones', Punto(5, 9), 'derecha');
    expect(resultado, isTrue, reason: 'El barco debe poder colocarse si su última pieza está en x=9 o y=9.');
    expect(flotilla.barcos.length, 1);
  });

  });

  group('Pruebas de Reglas de Composición de la Flotilla', () {
    late Flotilla flotilla;

    setUp(() {
      flotilla = Flotilla();
    });

    test('No se puede agregar el mismo tipo de barco dos veces', () {
      flotilla.agregarBarco('submarino', Punto(0, 0), 'derecha');
      final segundoIntento = flotilla.agregarBarco('submarino', Punto(5, 5), 'abajo');
      expect(segundoIntento, isFalse, reason: 'No debería ser posible agregar un segundo submarino.');
      expect(flotilla.barcos.length, 1, reason: 'El número de barcos no debe cambiar.');
    });

    test('No se puede agregar un sexto barco a la flotilla', () {
      flotilla.agregarBarco('bote', Punto(0, 0), 'derecha');
      flotilla.agregarBarco('lancha', Punto(0, 2), 'derecha');
      flotilla.agregarBarco('submarino', Punto(0, 4), 'derecha');
      flotilla.agregarBarco('crucero', Punto(0, 6), 'derecha');
      flotilla.agregarBarco('portaviones', Punto(0, 8), 'derecha');

      expect(flotilla.barcos.length, 5);
      expect(flotilla.estaCompleta, isTrue);

      final sextoIntento = flotilla.agregarBarco('bote', Punto(9, 9), 'derecha');
      expect(sextoIntento, isFalse, reason: 'No se debe poder agregar un sexto barco.');
      expect(flotilla.barcos.length, 5);
    });

    test('Se puede crear una flotilla completa y válida', () {
      expect(flotilla.agregarBarco('portaviones', Punto(0, 0), 'derecha'), isTrue);
      expect(flotilla.agregarBarco('crucero', Punto(0, 2), 'derecha'), isTrue);
      expect(flotilla.agregarBarco('submarino', Punto(0, 4), 'derecha'), isTrue);
      expect(flotilla.agregarBarco('lancha', Punto(0, 6), 'derecha'), isTrue);
      expect(flotilla.agregarBarco('bote', Punto(0, 8), 'derecha'), isTrue);

      expect(flotilla.barcos.length, 5);
      expect(flotilla.estaCompleta, isTrue);

      final tiposAgregados = flotilla.barcos.map((b) => b.nombre.toLowerCase()).toSet();
      expect(tiposAgregados, equals({'bote', 'lancha', 'submarino', 'crucero', 'portaviones'}));
    });
  });

  group('Pruebas de Jugador, Nombre y Partida', () {
    test('El nombre de jugador se valida correctamente', () {
      expect(() => Nombre('Ana'), throwsA(isA<ErrorLongitudMinima>()));
      expect(() => Nombre('UsuarioValido'), returnsNormally);
    });

    test('Una partida se crea con el estado "creada"', () {
      final j1 = Jugador(Nombre('JuanCarlos'));
      final j2 = Jugador(Nombre('MariaElena'));
      final partida = Partida(j1, j2);
      expect(partida.estado, EstadoPartida.creada);
    });

    test('El estado de la partida cambia a "iniciada"', () {
      final j1 = Jugador(Nombre('JuanCarlos'));
      final j2 = Jugador(Nombre('MariaElena'));
      final partida = Partida(j1, j2);
      partida.iniciar();
      expect(partida.estado, EstadoPartida.iniciada);
    });
  });
}