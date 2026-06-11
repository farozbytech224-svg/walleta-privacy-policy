import 'package:bolokada/models/course.dart';
import 'package:bolokada/models/lesson.dart';
import 'package:bolokada/providers/cart_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const course = Course(
    id: 'c1',
    title: 'Test',
    instructor: 'Prof',
    description: 'desc',
    category: 'Développement',
    price: 25000,
    rating: 4.8,
    reviewsCount: 10,
    studentsCount: 100,
    imageUrl: '',
    lessons: [
      Lesson(id: 'l1', title: 'A', duration: Duration(minutes: 30)),
      Lesson(id: 'l2', title: 'B', duration: Duration(minutes: 45)),
    ],
  );

  group('Course', () {
    test('formate le prix avec séparateur de milliers', () {
      expect(course.formattedPrice, '25 000 FCFA');
    });

    test('affiche "Gratuit" quand le prix est nul', () {
      const free = Course(
        id: 'c2',
        title: 'Gratuit',
        instructor: 'Prof',
        description: '',
        category: 'Business',
        price: 0,
        rating: 4,
        reviewsCount: 0,
        studentsCount: 0,
        imageUrl: '',
        lessons: [],
      );
      expect(free.formattedPrice, 'Gratuit');
    });

    test('calcule la durée totale des leçons', () {
      expect(course.totalDuration, const Duration(minutes: 75));
      expect(course.formattedTotalDuration, '1 h 15 min');
    });
  });

  group('CartProvider', () {
    test('ajoute et retire une formation du panier', () {
      final cart = CartProvider();
      cart.addToCart(course);
      expect(cart.cartCount, 1);
      expect(cart.isInCart(course), true);
      expect(cart.cartTotal, 25000);

      cart.removeFromCart(course);
      expect(cart.cartCount, 0);
    });

    test('le paiement déplace le panier vers les achats', () {
      final cart = CartProvider();
      cart.addToCart(course);
      cart.checkout();
      expect(cart.cartCount, 0);
      expect(cart.isPurchased(course), true);
    });

    test('ne rajoute pas une formation déjà achetée', () {
      final cart = CartProvider();
      cart.buyNow(course);
      cart.addToCart(course);
      expect(cart.cartCount, 0);
      expect(cart.purchased.length, 1);
    });
  });
}
