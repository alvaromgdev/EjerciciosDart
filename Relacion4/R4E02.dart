/**
 * DART
 * RELACIÓN 4 - EJERCICIO 2
 * Álvaro Mozo Gaspar
 */

// Clase Restaurant
class Restaurant {
  Restaurant({
    required this.name,
    required this.cuisine,
    required this.ratings,
  });

  final String? name;
  final String? cuisine;
  final List<double> ratings;

  // Obtener el número total de ratings
  int getNumRatings() => this.ratings.length;

  // Añadir un nuevo rating
  void addRating(double rating) {
    if (rating >= 0 && rating <= 5) {
      this.ratings.add(rating);
    } else {
      print("Rating inválido. Debe estar entre 0 y 5.");
    }
  }

  // Añadir varios ratings a la vez
  void addRatings(List<double> newRatings) {
    for (var rating in newRatings) {
      addRating(rating);
    }
  }

  // Calcular la media de los ratings
  double getAverageRating() {
    if (this.ratings.isEmpty) {
      return 0.0;
    }
    this.ratings.forEach( (rating) => print("Rating: $rating"));
    double sum = this.ratings.reduce((a, b) => a + b);
    return sum / this.ratings.length;
  }
}

void main() {
  // Crear un restaurante con tres valoraciones iniciales
  Restaurant restaurante = Restaurant(
    name: "La Trattoria",
    cuisine: "Italiana",
    ratings: [4.5, 3.5, 5.0],
  );

  // Mostrar los datos iniciales
  print("Restaurante: ${restaurante.name}");
  print("Tipo de cocina: ${restaurante.cuisine}");

  // Obtener el número de valoraciones
  print("Número de valoraciones: ${restaurante.getNumRatings()}");

  // Añadir una valoración
  restaurante.addRating(4.0);

  // Añadir varias valoraciones
  restaurante.addRatings([3.0, 4.5, 5.0]);

  // Mostrar el resultado final
  print("\nNúmero final de valoraciones: ${restaurante.getNumRatings()}");
  print("Media de valoraciones: ${restaurante.getAverageRating().toStringAsFixed(2)}");
}