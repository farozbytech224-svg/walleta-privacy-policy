import 'package:flutter/foundation.dart';

import '../models/course.dart';

/// Gère le panier et les formations achetées par l'utilisateur.
class CartProvider extends ChangeNotifier {
  final List<Course> _cart = [];
  final List<Course> _purchased = [];

  List<Course> get cart => List.unmodifiable(_cart);
  List<Course> get purchased => List.unmodifiable(_purchased);

  int get cartCount => _cart.length;

  double get cartTotal => _cart.fold(0, (sum, c) => sum + c.price);

  bool isInCart(Course course) => _cart.any((c) => c.id == course.id);
  bool isPurchased(Course course) =>
      _purchased.any((c) => c.id == course.id);

  void addToCart(Course course) {
    if (!isInCart(course) && !isPurchased(course)) {
      _cart.add(course);
      notifyListeners();
    }
  }

  void removeFromCart(Course course) {
    _cart.removeWhere((c) => c.id == course.id);
    notifyListeners();
  }

  /// Simule un paiement : déplace tout le panier vers les formations achetées.
  void checkout() {
    _purchased.addAll(_cart);
    _cart.clear();
    notifyListeners();
  }

  /// Achat direct d'une seule formation (bouton "Acheter maintenant").
  void buyNow(Course course) {
    if (!isPurchased(course)) {
      _purchased.add(course);
      _cart.removeWhere((c) => c.id == course.id);
      notifyListeners();
    }
  }
}
