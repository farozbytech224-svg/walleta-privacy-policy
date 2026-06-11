import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/course.dart';
import '../models/lesson.dart';

/// Données de démonstration. À remplacer par une vraie API / backend
/// (par exemple Supabase ou Firebase) lors de la mise en production.
class MockData {
  static const List<Category> categories = [
    Category(id: 'dev', name: 'Développement', icon: Icons.code),
    Category(id: 'design', name: 'Design', icon: Icons.brush),
    Category(id: 'business', name: 'Business', icon: Icons.trending_up),
    Category(id: 'marketing', name: 'Marketing', icon: Icons.campaign),
    Category(id: 'photo', name: 'Photo & Vidéo', icon: Icons.camera_alt),
    Category(id: 'langues', name: 'Langues', icon: Icons.translate),
  ];

  static final List<Course> courses = [
    Course(
      id: 'c1',
      title: 'Flutter de Zéro à Expert',
      instructor: 'Farozby Tech',
      category: 'Développement',
      price: 25000,
      rating: 4.8,
      reviewsCount: 1245,
      studentsCount: 8900,
      level: 'Débutant à avancé',
      imageUrl: 'https://picsum.photos/seed/flutter/600/360',
      description:
          'Apprends à créer des applications mobiles Android et iOS avec '
          'Flutter et Dart. De l\'installation jusqu\'à la publication sur '
          'les stores, ce cours couvre tout ce dont tu as besoin pour '
          'devenir développeur mobile professionnel.',
      lessons: const [
        Lesson(
            id: 'l1',
            title: 'Introduction & installation',
            duration: Duration(minutes: 14),
            isFreePreview: true),
        Lesson(
            id: 'l2',
            title: 'Les widgets de base',
            duration: Duration(minutes: 28)),
        Lesson(
            id: 'l3',
            title: 'Gestion de l\'état avec Provider',
            duration: Duration(minutes: 42)),
        Lesson(
            id: 'l4',
            title: 'Navigation et routes',
            duration: Duration(minutes: 33)),
        Lesson(
            id: 'l5',
            title: 'Connexion à une API',
            duration: Duration(minutes: 51)),
      ],
    ),
    Course(
      id: 'c2',
      title: 'UI/UX Design avec Figma',
      instructor: 'Awa Diallo',
      category: 'Design',
      price: 18000,
      rating: 4.6,
      reviewsCount: 842,
      studentsCount: 5400,
      level: 'Débutant',
      imageUrl: 'https://picsum.photos/seed/figma/600/360',
      description:
          'Maîtrise Figma et les principes du design d\'interface pour créer '
          'des maquettes d\'applications modernes et professionnelles.',
      lessons: const [
        Lesson(
            id: 'l1',
            title: 'Découvrir Figma',
            duration: Duration(minutes: 18),
            isFreePreview: true),
        Lesson(
            id: 'l2',
            title: 'Couleurs et typographie',
            duration: Duration(minutes: 25)),
        Lesson(
            id: 'l3',
            title: 'Composants et auto-layout',
            duration: Duration(minutes: 37)),
        Lesson(
            id: 'l4',
            title: 'Prototypage interactif',
            duration: Duration(minutes: 29)),
      ],
    ),
    Course(
      id: 'c3',
      title: 'Lancer son business en ligne',
      instructor: 'Moussa Koné',
      category: 'Business',
      price: 0,
      rating: 4.4,
      reviewsCount: 510,
      studentsCount: 12300,
      level: 'Tous niveaux',
      imageUrl: 'https://picsum.photos/seed/business/600/360',
      description:
          'Un cours gratuit pour comprendre les bases de l\'entrepreneuriat '
          'numérique : trouver une idée, valider son marché et faire ses '
          'premières ventes.',
      lessons: const [
        Lesson(
            id: 'l1',
            title: 'Trouver une idée rentable',
            duration: Duration(minutes: 20),
            isFreePreview: true),
        Lesson(
            id: 'l2',
            title: 'Valider son marché',
            duration: Duration(minutes: 24)),
        Lesson(
            id: 'l3',
            title: 'Les premières ventes',
            duration: Duration(minutes: 31)),
      ],
    ),
    Course(
      id: 'c4',
      title: 'Marketing digital & réseaux sociaux',
      instructor: 'Fatou Sow',
      category: 'Marketing',
      price: 15000,
      rating: 4.7,
      reviewsCount: 968,
      studentsCount: 7600,
      level: 'Intermédiaire',
      imageUrl: 'https://picsum.photos/seed/marketing/600/360',
      description:
          'Crée des campagnes performantes sur Facebook, Instagram et TikTok '
          'et développe la visibilité de ta marque.',
      lessons: const [
        Lesson(
            id: 'l1',
            title: 'Stratégie de contenu',
            duration: Duration(minutes: 22),
            isFreePreview: true),
        Lesson(
            id: 'l2',
            title: 'Publicité Facebook & Instagram',
            duration: Duration(minutes: 45)),
        Lesson(
            id: 'l3',
            title: 'Analyser ses résultats',
            duration: Duration(minutes: 27)),
      ],
    ),
    Course(
      id: 'c5',
      title: 'Photographie au smartphone',
      instructor: 'Ibrahim Traoré',
      category: 'Photo & Vidéo',
      price: 12000,
      rating: 4.5,
      reviewsCount: 333,
      studentsCount: 2100,
      level: 'Débutant',
      imageUrl: 'https://picsum.photos/seed/photo/600/360',
      description:
          'Apprends à prendre des photos professionnelles avec ton téléphone '
          'et à les retoucher comme un pro.',
      lessons: const [
        Lesson(
            id: 'l1',
            title: 'Composition et lumière',
            duration: Duration(minutes: 19),
            isFreePreview: true),
        Lesson(
            id: 'l2',
            title: 'Réglages avancés',
            duration: Duration(minutes: 26)),
        Lesson(
            id: 'l3',
            title: 'Retouche mobile',
            duration: Duration(minutes: 23)),
      ],
    ),
    Course(
      id: 'c6',
      title: 'Anglais professionnel',
      instructor: 'Sarah Johnson',
      category: 'Langues',
      price: 20000,
      rating: 4.9,
      reviewsCount: 1502,
      studentsCount: 15800,
      level: 'Intermédiaire',
      imageUrl: 'https://picsum.photos/seed/english/600/360',
      description:
          'Améliore ton anglais pour le monde du travail : emails, réunions, '
          'présentations et entretiens d\'embauche.',
      lessons: const [
        Lesson(
            id: 'l1',
            title: 'Se présenter en anglais',
            duration: Duration(minutes: 16),
            isFreePreview: true),
        Lesson(
            id: 'l2',
            title: 'Rédiger des emails pro',
            duration: Duration(minutes: 30)),
        Lesson(
            id: 'l3',
            title: 'Réussir un entretien',
            duration: Duration(minutes: 35)),
      ],
    ),
  ];

  static List<Course> get featured =>
      courses.where((c) => c.rating >= 4.7).toList();
}
