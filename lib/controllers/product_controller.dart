import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as htttp;

import '../models/product.dart';

class ProductController extends ChangeNotifier {
  //URL de l'API
  final String apiUrl = 'https://dummyjson.com/products';

  // Liste des produits
  List<Product> products = [];

  // Etat de chargement
  bool isLoading = false;

  // Gestion des erreurs
  String? errorMessage;

  // Méthode de récupération des produits
  Future<void> fetchProducts() async {
    // Début du chargement
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      // Requete HTTP GET
      final response = await htttp.get(Uri.parse(apiUrl));
      // Vérification du statut HTTP
      if (response.statusCode ==200) {
        // Conbversion JSON
        final Map<String, dynamic> data = jsonDecode(response.body);

        // Récupération du tableau produits
        final List<dynamic> productList = data['products'];

        //Conversion en liste d'objet "Product"
        products = productList.map((item) {
          return Product.fromJson(item);
        }).toList();
      } else {
        throw Exception(
          'Erreur server : ${response.statusCode}'
        );
      }
    } catch (e) {
      errorMessage = "Impossible de charger les produits.";
      debugPrint('Erreur : $e');
    }finally{
      // Fin du chargement
      isLoading = false;

      // Notification de la view
      notifyListeners();
    }
  }
}