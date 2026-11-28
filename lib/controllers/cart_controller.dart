import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartController extends ChangeNotifier {
  // Instance unique (singleton) : toutes les pages partagent le même panier
  static final CartController instance = CartController._();

  CartController._();

  // Clé utilisée pour enregistrer le panier sur le téléphone
  static const String _storageKey = 'cart';

  // Lignes du panier
  final List<CartItem> items = [];

  // Nombre total d'articles (en comptant les quantités)
  int get itemCount {
    int count = 0;
    for (final item in items) {
      count += item.quantity;
    }
    return count;
  }

  // Montant total du panier
  double get totalPrice {
    double total = 0;
    for (final item in items) {
      total += item.total;
    }
    return total;
  }

  // Chargement du panier enregistré (appelé au démarrage de l'application)
  Future<void> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? data = prefs.getString(_storageKey);
      if (data == null) return;

      // Conversion du texte JSON en liste de CartItem
      final List<dynamic> list = jsonDecode(data);
      items
        ..clear()
        ..addAll(list.map((item) => CartItem.fromJson(item)));
      notifyListeners();
    } catch (e) {
      // Données illisibles : on repart d'un panier vide
      debugPrint('Erreur chargement panier : $e');
    }
  }

  // Enregistrement du panier sur le téléphone
  Future<void> _saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String data =
          jsonEncode(items.map((item) => item.toJson()).toList());
      await prefs.setString(_storageKey, data);
    } catch (e) {
      debugPrint('Erreur sauvegarde panier : $e');
    }
  }

  // Après chaque modification : mise à jour des vues + sauvegarde
  void _update() {
    notifyListeners();
    _saveCart();
  }

  // Recherche d'une ligne par produit (null si absente)
  CartItem? _findItem(Product product) {
    for (final item in items) {
      if (item.product.id == product.id) return item;
    }
    return null;
  }

  // Ajout d'un produit : si déjà présent, on augmente la quantité
  // Retourne false si le stock est atteint
  bool addProduct(Product product) {
    final item = _findItem(product);
    if (item == null) {
      if (product.stock <= 0) return false;
      items.add(CartItem(product: product));
    } else {
      if (item.quantity >= product.stock) return false;
      item.quantity++;
    }
    _update();
    return true;
  }

  // Diminution de la quantité (suppression si elle tombe à 0)
  void decreaseQuantity(Product product) {
    final item = _findItem(product);
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      items.remove(item);
    }
    _update();
  }

  // Suppression d'une ligne
  void removeProduct(Product product) {
    items.removeWhere((item) => item.product.id == product.id);
    _update();
  }

  // Vider le panier
  void clear() {
    items.clear();
    _update();
  }
}
