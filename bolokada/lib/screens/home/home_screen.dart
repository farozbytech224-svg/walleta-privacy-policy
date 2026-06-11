import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../data/mock_data.dart';
import '../../models/category.dart';
import '../../models/course.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/course_card.dart';
import '../../widgets/featured_course_card.dart';
import '../course_detail/course_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  String? _selectedCategory;

  List<Course> get _filtered {
    return MockData.courses.where((c) {
      final matchesQuery = _query.isEmpty ||
          c.title.toLowerCase().contains(_query.toLowerCase()) ||
          c.instructor.toLowerCase().contains(_query.toLowerCase());
      final matchesCategory =
          _selectedCategory == null || c.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  void _openCourse(Course course) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CourseDetailScreen(course: course)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final name = user?.fullName ?? 'invité';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Bonjour 👋',
                                  style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 14)),
                              Text(
                                name,
                                style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          radius: 24,
                          backgroundColor:
                              AppColors.primary.withValues(alpha: 0.12),
                          child: const Icon(Icons.notifications_none,
                              color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      onChanged: (v) => setState(() => _query = v),
                      decoration: const InputDecoration(
                        hintText: 'Rechercher une formation...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _CategoriesRow(
                      selected: _selectedCategory,
                      onSelected: (cat) => setState(() {
                        _selectedCategory =
                            _selectedCategory == cat ? null : cat;
                      }),
                    ),
                  ],
                ),
              ),
            ),
            if (_query.isEmpty && _selectedCategory == null) ...[
              const SliverToBoxAdapter(
                child: _SectionHeader(title: 'Populaires 🔥'),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 230,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: MockData.featured.length,
                    itemBuilder: (_, i) {
                      final course = MockData.featured[i];
                      return FeaturedCourseCard(
                        course: course,
                        onTap: () => _openCourse(course),
                      );
                    },
                  ),
                ),
              ),
            ],
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: _selectedCategory ?? 'Toutes les formations',
              ),
            ),
            if (_filtered.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(
                    child: Text('Aucune formation trouvée.',
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) {
                      final course = _filtered[i];
                      return CourseCard(
                        course: course,
                        onTap: () => _openCourse(course),
                      );
                    },
                    childCount: _filtered.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoriesRow extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onSelected;

  const _CategoriesRow({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: MockData.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final Category cat = MockData.categories[i];
          final isSelected = selected == cat.name;
          return ChoiceChip(
            label: Text(cat.name),
            avatar: Icon(
              cat.icon,
              size: 18,
              color: isSelected ? Colors.white : AppColors.primary,
            ),
            selected: isSelected,
            onSelected: (_) => onSelected(cat.name),
            backgroundColor: AppColors.surface,
            selectedColor: AppColors.primary,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0xFFE4E4F0)),
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
