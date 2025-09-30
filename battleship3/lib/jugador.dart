import 'flotilla.dart';
import 'nombre.dart';

class Jugador {
  final Nombre nombre;
  final Flotilla flotilla = Flotilla();

  Jugador(this.nombre);

  @override
  String toString() {
    return 'Jugador(nombre: ${nombre.valor})';
  }
}