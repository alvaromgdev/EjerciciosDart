/**
 * DART
 * RELACIÓN 4 - EJERCICIO 1
 * Álvaro Mozo Gaspar
 */

// Clase Persona
class Persona {
  String? nombre;
  int? edad;
  double? altura;

  Persona(String? nombre, int? edad, double? altura) {
    this.nombre = nombre;
    this.edad = edad;
    this.altura = altura;
  }

  void personaDescripcion() => print("Nombre: ${this.nombre} - Edad: ${this.edad} años - Altura: ${this.altura} m");

  @override
  String toString() => "Nombre: ${this.nombre} - Edad: ${this.edad} años - Altura: ${this.altura} m";
}

void main() {
  Persona persona1 = Persona("Alvaro", 20, 1.75);
  Persona persona2 = Persona("Juan", 25, 1.80);
  Persona persona3 = Persona("María", 30, 1.65);

  persona1.personaDescripcion();
  persona2.personaDescripcion();
  persona3.personaDescripcion();

  print(persona1.toString());
  print(persona2.toString());
  print(persona3.toString());
}