// Librería de métodos en común para los ejercicios de la relación 4

bool listEquals<T>(List<T>? a, List<T>? b) {
  if (a == null) {
    return b == null; // Comprobación de nulos: si a es nulo, b también debe ser nulo para que sean iguales
  }
  if (b == null || a.length != b.length) {
    return false; // Si b es null o tienen diferente tamaño, no son iguales
  }
  if (identical(a, b))  {
    return true; // Si son la misma instancia, son iguales
  }
  // Recorremos ambas listas por índice y comparamos elemento por elemento
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false; // Si encontramos un elemento diferente, no son iguales
    }
  }
  return true;
}