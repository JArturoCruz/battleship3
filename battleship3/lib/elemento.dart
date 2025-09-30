import 'punto.dart';

class Elemento {
  final Punto coordenadaInicial;
  final int tamano;
  final String direccion;

  Elemento(this.coordenadaInicial, this.tamano, this.direccion);
  List<Punto> get posiciones {
    final listaPosiciones = <Punto>[];
    for (int i = 0; i < tamano; i++) {
      int x = coordenadaInicial.x;
      int y = coordenadaInicial.y;

      switch (direccion.toLowerCase()) {
        case 'arriba':
          y -= i;
          break;
        case 'abajo':
          y += i;
          break;
        case 'derecha':
          x += i;
          break;
        case 'izquierda':
          x -= i;
          break;
        default:
        
      }
      listaPosiciones.add(Punto(x, y));
    }
    return listaPosiciones;
  }
}