import 'dart:math';

class Punto {
  final int x;
  final int y;

  Punto(this.x, this.y);
  double distanciaA(Punto otro) {
    return sqrt(pow(x - otro.x, 2) + pow(y - otro.y, 2));
  }
  int distanciaAbsolutaA(Punto otro) {
    return max((x - otro.x).abs(), (y - otro.y).abs());
  }
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Punto && runtimeType == other.runtimeType && x == other.x && y == other.y;

  @override
  int get hashCode => x.hashCode ^ y.hashCode;

  @override
  String toString() {
    return 'Punto(x: $x, y: $y)';
  }
}