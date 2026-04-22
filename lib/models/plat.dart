// lib/models/plat.dart

class Plat {
  String nom;
  double prix;
  bool vegetarien;

  Plat(this.nom, this.prix, this.vegetarien) {
    if (prix < 0) {
      throw Exception("Le prix ne peut pas être négatif.");
    }
  }

  double getPrix() => prix;

  @override
  String toString() {
    return "$nom | ${prix.toStringAsFixed(2)} € | "
        "${vegetarien ? "Végétarien" : "Non-végétarien"}";
  }
}
