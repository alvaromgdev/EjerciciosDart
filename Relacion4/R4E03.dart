/**
 * DART
 * RELACIÓN 4 - EJERCICIO 3
 * Álvaro Mozo Gaspar
 */

import 'dart:io';

// Clase BanderaFranjas
class BanderaFranjas {
  bool isHorizontal;
  List<String> colores;
  String? paisOrg;

  // Constructor
  BanderaFranjas(this.isHorizontal, this.colores, [this.paisOrg]);

  // Mostrar la bandera
  void mostrarBandera() {
    if (colores.isEmpty) {
      print("La bandera no tiene colores.");
    } else if (isHorizontal) {
      for (String color in colores) {
        print(color);
      }
    } else {
      for (int i = 0; i < 5; i++) {
        for (String color in colores) {
          stdout.write("$color\t");
        }
        stdout.writeln();
      }
    }
  }

  // Comprobar si dos banderas son idénticas
  bool mismaBandera(BanderaFranjas otraBandera) {
    return isHorizontal == otraBandera.isHorizontal &&
        listEquals(colores, otraBandera.colores);
  }

  // Comprobar si tienen los mismos colores y diferente orientación
  bool mismosColoresDiferenteOrientacion(BanderaFranjas otraBandera) {
    return isHorizontal != otraBandera.isHorizontal &&
        listEquals(colores, otraBandera.colores);
  }

  // Invertir el orden de los colores
  void invertirColores() {
    colores = colores.reversed.toList();
  }

  // Cambiar la orientación
  void cambiarOrientacion() {
    isHorizontal = !isHorizontal;
  }
}

// Comparar dos listas
bool listEquals<T>(List<T>? a, List<T>? b) {
  if (a == null) {
    return b == null;
  }

  if (b == null || a.length != b.length) {
    return false;
  }

  if (identical(a, b)) {
    return true;
  }

  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }

  return true;
}

void main() {
  // Crear tres banderas
  BanderaFranjas espana = BanderaFranjas(
    true,
    ["rojo", "amarillo", "rojo"],
    "España",
  );

  BanderaFranjas espanaVertical = BanderaFranjas(
    false,
    ["rojo", "amarillo", "rojo"],
    "España",
  );

  BanderaFranjas alemania = BanderaFranjas(
    true,
    ["negro", "rojo", "amarillo"],
    "Alemania",
  );

  BanderaFranjas francia = BanderaFranjas(
    false,
    ["azul", "blanco", "rojo"],
    "Francia",
  );

  // Mostrar las banderas
  print("BANDERA DE ESPAÑA:");
  espana.mostrarBandera();

  print("\nBANDERA DE ESPAÑA (VERTICAL):");
  espanaVertical.mostrarBandera();

  print("BANDERA DE ALEMANIA:");
  alemania.mostrarBandera();

  print("BANDERA DE FRANCIA:");
  francia.mostrarBandera();

  // Comparar banderas idénticas
  print("\n¿España y España vertical son idénticas?");
  print(espana.mismaBandera(espanaVertical));

  // Comparar mismos colores con diferente orientación
  print("\n¿España tiene los mismos colores con diferente orientación?");
  print(espana.mismosColoresDiferenteOrientacion(espanaVertical));

  // Comparar banderas diferentes
  print("\n¿España y Alemania son idénticas?");
  print(espana.mismaBandera(alemania));

  // Invertir el orden de los colores
  print("\nInvertimos los colores de España:");
  espana.invertirColores();
  espana.mostrarBandera();

  print("\nInvertimos los colores de Alemania:");
  alemania.invertirColores();
  alemania.mostrarBandera();

  print("\nInvertimos los colores de Francia:");
  francia.invertirColores();
  francia.mostrarBandera();

  // Cambiar la orientación
  print("\nCambiamos la orientación de España:");
  espana.cambiarOrientacion();
  espana.mostrarBandera();

}