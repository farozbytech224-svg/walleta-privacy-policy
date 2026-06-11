import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/course.dart';
import '../../models/lesson.dart';
import '../../providers/cart_provider.dart';

class CourseDetailScreen extends StatelessWidget {
  final Course course;
  const CourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final isPurchased = cart.isPurchased(course);
    final isInCart = cart.isInCart(course);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    course.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.primary),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.55),
                        ],
                      ),
                    ),
                  ),
                  const Center(
                    child: Icon(Icons.play_circle_fill,
                        size: 64, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      course.category,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    course.title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.person_outline,
                          size: 18, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text('Par ${course.instructor}',
                          style: const TextStyle(
                              color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 20,
                    runSpacing: 8,
                    children: [
                      _MetaChip(
                          icon: Icons.star,
                          color: AppColors.accent,
                          label:
                              '${course.rating} (${course.reviewsCount})'),
                      _MetaChip(
                          icon: Icons.people_outline,
                          label: '${course.studentsCount} étudiants'),
                      _MetaChip(
                          icon: Icons.play_lesson_outlined,
                          label: '${course.lessonsCount} leçons'),
                      _MetaChip(
                          icon: Icons.schedule,
                          label: course.formattedTotalDuration),
                      _MetaChip(
                          icon: Icons.signal_cellular_alt, label: course.level),
                    ],
                  ),
                  const Divider(height: 36),
                  const Text('À propos de cette formation',
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    course.description,
                    style: const TextStyle(
                        color: AppColors.textSecondary, height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Contenu du cours',
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold)),
                      Text('${course.lessonsCount} leçons',
                          style: const TextStyle(
                              color: AppColors.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...course.lessons.asMap().entries.map(
                        (e) => _LessonTile(
                          index: e.key + 1,
                          lesson: e.value,
                          unlocked: isPurchased || e.value.isFreePreview,
                        ),
                      ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _BottomBar(
        course: course,
        isPurchased: isPurchased,
        isInCart: isInCart,
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  const _MetaChip({required this.icon, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color ?? AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 13, color: AppColors.textSecondary)),
      ],
    );
  }
}

class _LessonTile extends StatelessWidget {
  final int index;
  final Lesson lesson;
  final bool unlocked;
  const _LessonTile({
    required this.index,
    required this.lesson,
    required this.unlocked,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
        child: Text('$index',
            style: const TextStyle(
                color: AppColors.primary, fontWeight: FontWeight.bold)),
      ),
      title: Text(lesson.title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(lesson.formattedDuration),
      trailing: Icon(
        unlocked ? Icons.play_circle_outline : Icons.lock_outline,
        color: unlocked ? AppColors.primary : AppColors.textSecondary,
      ),
      onTap: unlocked
          ? () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Lecture : ${lesson.title}')),
              )
          : null,
    );
  }
}

class _BottomBar extends StatelessWidget {
  final Course course;
  final bool isPurchased;
  final bool isInCart;
  const _BottomBar({
    required this.course,
    required this.isPurchased,
    required this.isInCart,
  });

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: isPurchased
          ? ElevatedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bon apprentissage ! 🎓')),
              ),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Continuer la formation'),
            )
          : Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Prix',
                        style: TextStyle(
                            color: AppColors.textSecondary, fontSize: 12)),
                    Text(
                      course.formattedPrice,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: course.price == 0
                            ? AppColors.success
                            : AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: course.price == 0
                      ? ElevatedButton(
                          onPressed: () {
                            cart.buyNow(course);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Formation ajoutée à tes cours !')),
                            );
                          },
                          child: const Text('S\'inscrire'),
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: isInCart
                                    ? null
                                    : () {
                                        cart.addToCart(course);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content:
                                                  Text('Ajouté au panier')),
                                        );
                                      },
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(52),
                                  side: const BorderSide(
                                      color: AppColors.primary),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: Icon(
                                  isInCart
                                      ? Icons.check
                                      : Icons.add_shopping_cart,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: () {
                                  cart.buyNow(course);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text('Achat réussi ! 🎉')),
                                  );
                                },
                                child: const Text('Acheter'),
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
    );
  }
}
