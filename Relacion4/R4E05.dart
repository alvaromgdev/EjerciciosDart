/**
 * DART
 * RELACIÓN 4 - EJERCICIO 5
 * Álvaro Mozo Gaspar
 */

class Vector {
  double x;
  double y;
  double z;

  // Constructor
  Vector(this.x, this.y, this.z);

  // Método para sumar dos vectores
  Vector sumar(Vector otro) {
    return Vector(this.x + otro.x, this.y + otro.y, this.z + otro.z);
  }

  // Método para restar dos vectores
  Vector restar(Vector otro) {
    return Vector(this.x - otro.x, this.y - otro.y, this.z - otro.z);
  }

  // Método para multiplicar un vector por un escalar
  Vector multiplicar(double escalar) {
    return Vector(this.x * escalar, this.y * escalar, this.z * escalar);
  }

  // Método para dividir un vector por un escalar
  Vector dividir(double escalar) {
    if (escalar == 0) {
      throw ArgumentError("No se puede dividir por 0");
    }
    return Vector(this.x / escalar, this.y / escalar, this.z / escalar);
  }

  @override
  String toString() => "Vector($x, $y, $z)";
}