// lib/models/plat_special.dart

import 'plat.dart';

class PlatSpecial extends Plat {
  double reduction;

  PlatSpecial(String nom, double prix, bool vegetarien, this.reduction)
    : super(nom, prix, vegetarien);

  @override
  double getPrix() {
    return prix - (prix * reduction / 100);
  }

  @override
  String toString() {
    return "$nom | Promo: ${getPrix().toStringAsFixed(2)} € "
        "(-$reduction%) | "
        "${vegetarien ? "Végétarien" : "Non-végétarien"}";
  }
}
