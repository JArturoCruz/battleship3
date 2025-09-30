import 'jugador.dart';

enum EstadoPartida { creada, iniciada, terminada }

class Partida {
  final Jugador jugador1;
  final Jugador jugador2;
  EstadoPartida estado;

  Partida(this.jugador1, this.jugador2) : estado = EstadoPartida.creada;

  void iniciar() {
    estado = EstadoPartida.iniciada;
    print("La partida entre ${jugador1.nombre} y ${jugador2.nombre} ha iniciado.");
  }

  void terminar() {
    estado = EstadoPartida.terminada;
    print("La partida ha terminado.");
  }
}