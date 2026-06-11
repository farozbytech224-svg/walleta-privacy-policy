import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  String _formatPrice(double value) {
    final asInt = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < asInt.length; i++) {
      if (i > 0 && (asInt.length - i) % 3 == 0) buffer.write(' ');
      buffer.write(asInt[i]);
    }
    return '${buffer.toString()} FCFA';
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.cart;

    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier')),
      body: items.isEmpty
          ? const _EmptyState()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (_, i) {
                      final course = items[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(8),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              course.imageUrl,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 60,
                                height: 60,
                                color:
                                    AppColors.primary.withValues(alpha: 0.1),
                                child: const Icon(Icons.book,
                                    color: AppColors.primary),
                              ),
                            ),
                          ),
                          title: Text(course.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 14)),
                          subtitle: Text(course.formattedPrice,
                              style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold)),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.redAccent),
                            onPressed: () =>
                                context.read<CartProvider>().removeFromCart(course),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                _CheckoutBar(
                  total: _formatPrice(cart.cartTotal),
                  onCheckout: () {
                    context.read<CartProvider>().checkout();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text(
                              'Paiement réussi ! Retrouve tes cours dans "Mes cours".')),
                    );
                  },
                ),
              ],
            ),
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  final String total;
  final VoidCallback onCheckout;
  const _CheckoutBar({required this.total, required this.onCheckout});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total',
                  style: TextStyle(
                      fontSize: 16, color: AppColors.textSecondary)),
              Text(total,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: onCheckout,
            icon: const Icon(Icons.lock_outline),
            label: const Text('Payer maintenant'),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 80, color: AppColors.primary.withValues(alpha: 0.4)),
          const SizedBox(height: 16),
          const Text('Ton panier est vide',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Ajoute des formations pour commencer.',
              style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
