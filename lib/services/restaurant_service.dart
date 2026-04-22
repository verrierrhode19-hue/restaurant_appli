// lib/services/restaurant_service.dart

import '../models/plat.dart';

class RestaurantService {
  List<Plat> menu = [];
  List<Plat> commande = [];

  // ====================
  // Gestion des plats
  // ====================
  void ajouterPlat(Plat plat) {
    menu.add(plat);
  }

  void afficherPlats() {
    if (menu.isEmpty) {
      print("Aucun plat disponible.");
      return;
    }

    for (int i = 0; i < menu.length; i++) {
      print("${i + 1}. ${menu[i]}");
    }
  }

  void filtrerVegetariens() {
    for (var plat in menu.where((p) => p.vegetarien)) {
      print(plat);
    }
  }

  void filtrerNonVegetariens() {
    for (var plat in menu.where((p) => !p.vegetarien)) {
      print(plat);
    }
  }

  void filtrerPrixSuperieur(double x) {
    for (var plat in menu.where((p) => p.getPrix() > x)) {
      print(plat);
    }
  }

  // ====================
  // Gestion commande
  // ====================
  void ajouterCommande(String nomPlat) {
    try {
      Plat plat = menu.firstWhere(
        (p) => p.nom.toLowerCase() == nomPlat.toLowerCase(),
      );

      commande.add(plat);
      print("Plat ajouté à la commande.");
    } catch (e) {
      print("Erreur : plat inexistant.");
    }
  }

  void supprimerCommande(String nomPlat) {
    commande.removeWhere((p) => p.nom.toLowerCase() == nomPlat.toLowerCase());
  }

  void afficherCommande() {
    if (commande.isEmpty) {
      print("Commande vide.");
      return;
    }

    for (var plat in commande) {
      print(plat);
    }
  }

  double calculerTotal() {
    double total = 0;

    for (var plat in commande) {
      total += plat.getPrix();
    }

    return total;
  }
}
