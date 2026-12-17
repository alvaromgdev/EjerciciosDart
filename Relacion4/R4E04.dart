/**
 * DART
 * RELACIÓN 4 - EJERCICIO 4
 * Álvaro Mozo Gaspar
 */

// Clase Punto
class Punto {
  double x;
  double y;
  double z;

  // Constructor
  Punto(this.x, this.y, this.z);

  // Método para sumar dos puntos
  Punto sumar(Punto otro) {
    return Punto(this.x + otro.x, this.y + otro.y, this.z + otro.z);
  }

  // Método para restar dos puntos
  Punto restar(Punto otro) {
    return Punto(this.x - otro.x, this.y - otro.y, this.z - otro.z);
  }

  // Método para multiplicar un punto por un escalar
  Punto multiplicar(double escalar) {
    return Punto(this.x * escalar, this.y * escalar, this.z * escalar);
  }

  // Método para dividir un punto por un escalar
  Punto dividir(double escalar) {
    if (escalar == 0) {
      throw ArgumentError("No se puede dividir por 0");
    }
    return Punto(this.x / escalar, this.y / escalar, this.z / escalar);
  }

  @override
  String toString() => "Punto($x, $y, $z)";
}

void main() {
  // Crear dos puntos
  Punto punto1 = Punto(1.0, 2.0, 3.0);
  Punto punto2 = Punto(4.0, 5.0, 6.0);

  // Mostrar los puntos
  print("Punto 1: $punto1");
  print("Punto 2: $punto2");

  // Sumar los puntos
  Punto suma = punto1.sumar(punto2);
  print("Suma: $suma");

  // Restar los puntos
  Punto resta = punto1.restar(punto2);
  print("Resta: $resta");

  // Multiplicar el primer punto por un escalar
  double escalar = 2.0;
  Punto multiplicacion = punto1.multiplicar(escalar);
  print("Multiplicación por $escalar: $multiplicacion");

  // Dividir el segundo punto por un escalar
  Punto division = punto2.dividir(escalar);
  print("División por $escalar: $division");
}