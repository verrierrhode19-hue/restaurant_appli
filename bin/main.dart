// bin/main.dart

import 'dart:io';

import '../lib/models/plat.dart';
import '../lib/models/plat_special.dart';
import '../lib/services/restaurant_service.dart';

void main() {
  RestaurantService resto = RestaurantService();

  // Plats de base
  resto.ajouterPlat(Plat("Pizza", 12, false));
  resto.ajouterPlat(Plat("Salade", 8, true));
  resto.ajouterPlat(Plat("Pâtes", 10, true));
  resto.ajouterPlat(PlatSpecial("Burger Promo", 15, false, 20));

  while (true) {
    print("\n===== MENU =====");
    print("1. Afficher les plats");
    print("2. Ajouter un plat");
    print("3. Ajouter un plat à la commande");
    print("4. Afficher la commande");
    print("5. Filtrer les plats");
    print("6. Calculer le total");
    print("7. Quitter");

    stdout.write("Choix : ");
    String? choix = stdin.readLineSync();

    try {
      switch (choix) {
        case "1":
          resto.afficherPlats();
          break;

        case "2":
          stdout.write("Nom : ");
          String nom = stdin.readLineSync()!;

          stdout.write("Prix : ");
          double prix = double.parse(stdin.readLineSync()!);

          stdout.write("Végétarien (oui/non) : ");
          bool veg = stdin.readLineSync()!.toLowerCase() == "oui";

          resto.ajouterPlat(Plat(nom, prix, veg));
          print("Plat ajouté.");
          break;

        case "3":
          stdout.write("Nom du plat : ");
          String nom = stdin.readLineSync()!;
          resto.ajouterCommande(nom);
          break;

        case "4":
          resto.afficherCommande();
          break;

        case "5":
          print("1. Végétariens");
          print("2. Non-végétariens");
          print("3. Prix > X");

          stdout.write("Choix : ");
          String filtre = stdin.readLineSync()!;

          if (filtre == "1") {
            resto.filtrerVegetariens();
          } else if (filtre == "2") {
            resto.filtrerNonVegetariens();
          } else if (filtre == "3") {
            stdout.write("X = ");
            double x = double.parse(stdin.readLineSync()!);
            resto.filtrerPrixSuperieur(x);
          }
          break;

        case "6":
          print("Total : ${resto.calculerTotal().toStringAsFixed(2)} €");
          break;

        case "7":
          print("Au revoir !");
          return;

        default:
          print("Choix invalide.");
      }
    } catch (e) {
      print("Erreur de saisie : $e");
    }
  }
}
