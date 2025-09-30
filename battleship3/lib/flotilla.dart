import 'elemento.dart';
import 'punto.dart';

class Barco extends Elemento {
  final String nombre;

  Barco(this.nombre, Punto coordenadaInicial, int tamano, String direccion)
      : super(coordenadaInicial, tamano, direccion);
}

class Flotilla {
  final List<Barco> barcos = [];
  final Set<String> _tiposDeBarcosAgregados = {};
  static const int tamanoTablero = 10;
  static const Map<String, int> tamanos = {
    'bote': 1,
    'lancha': 2,
    'submarino': 3,
    'crucero': 4,
    'portaviones': 5,
  };

  bool get estaCompleta => barcos.length == 5;

  bool _estaDentroDelTablero(Barco barco) {
    for (final punto in barco.posiciones) {
      if (punto.x < 0 || punto.x >= tamanoTablero || punto.y < 0 || punto.y >= tamanoTablero) {
        print("Error: El barco '${barco.nombre}' se sale del tablero en la posición $punto.");
        return false;
      }
    }
    return true;
  }
  
  bool _tienePosicionValida(Barco nuevoBarco) {
    final nuevasPosiciones = nuevoBarco.posiciones;
    for (final barcoExistente in barcos) {
      final posicionesExistentes = barcoExistente.posiciones;
      for (final nuevaPos in nuevasPosiciones) {
        for (final posExistente in posicionesExistentes) {
          if (nuevaPos.distanciaAbsolutaA(posExistente) <= 1) {
            print("Conflicto: El barco '${nuevoBarco.nombre}' está muy cerca del barco '${barcoExistente.nombre}'.");
            return false;
          }
        }
      }
    }
    return true;
  }

  bool agregarBarco(String nombre, Punto coordenada, String direccion) {
    final nombreNormalizado = nombre.toLowerCase();

    if (estaCompleta) {
      print("Error: La flotilla ya tiene los 5 barcos permitidos.");
      return false;
    }
    if (!tamanos.containsKey(nombreNormalizado)) {
      print("Error: El tipo de barco '$nombre' no existe.");
      return false;
    }
    if (_tiposDeBarcosAgregados.contains(nombreNormalizado)) {
      print("Error: Ya existe un '$nombre' en la flotilla. No se pueden repetir barcos.");
      return false;
    }

    final nuevoBarco = Barco(
      nombre,
      coordenada,
      tamanos[nombreNormalizado]!,
      direccion,
    );

    if (!_estaDentroDelTablero(nuevoBarco)) {
      return false;
    }

    if (!_tienePosicionValida(nuevoBarco)) {
      return false;
    }

    barcos.add(nuevoBarco);
    _tiposDeBarcosAgregados.add(nombreNormalizado);
    print("Barco '${nuevoBarco.nombre}' agregado correctamente.");
    return true;
  }
}