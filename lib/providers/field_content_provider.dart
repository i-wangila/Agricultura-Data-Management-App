import 'package:flutter/material.dart';
import '../models/field_content_models.dart';

class FieldContentProvider extends ChangeNotifier {
  final Map<FieldCategory, List<FieldContentCard>> _content = {
    FieldCategory.crops: _getDefaultCropsContent(),
    FieldCategory.animals: _getDefaultAnimalsContent(),
    FieldCategory.poultry: _getDefaultPoultryContent(),
  };

  List<FieldContentCard> getContent(FieldCategory category) {
    final cards = _content[category] ?? [];
    cards.sort((a, b) => b.priority.compareTo(a.priority));
    return cards;
  }

  void updateCard(
    FieldCategory category,
    String cardId,
    FieldContentCard updatedCard,
  ) {
    final cards = _content[category];
    if (cards != null) {
      final index = cards.indexWhere((card) => card.id == cardId);
      if (index != -1) {
        cards[index] = updatedCard;
        notifyListeners();
      }
    }
  }

  void updateCardPriority(
    FieldCategory category,
    String cardId,
    int newPriority,
  ) {
    final cards = _content[category];
    if (cards != null) {
      final index = cards.indexWhere((card) => card.id == cardId);
      if (index != -1) {
        cards[index].priority = newPriority;
        notifyListeners();
      }
    }
  }

  static List<FieldContentCard> _getDefaultCropsContent() {
    return [
      FieldContentCard(
        id: 'crops_1',
        title: 'AGRICULTURE',
        description: 'PRESENTATION TEMPLATE',
        imageUrl:
            'https://images.unsplash.com/photo-1574943320219-553eb213f72d?w=800',
        type: CardType.imageBackground,
        priority: 5,
      ),
      FieldContentCard(
        id: 'crops_2',
        title: 'ORGANIC FARMING',
        description:
            'Organic farming is an agricultural practice that emphasizes the use of natural processes and materials.',
        imageUrl:
            'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=800',
        tag: '#agriculture',
        type: CardType.featured,
        priority: 4,
      ),
      FieldContentCard(
        id: 'crops_3',
        title: 'CROPS ORGANIC FARM',
        description: '',
        imageUrl:
            'https://images.unsplash.com/photo-1592841200221-a6898f307baa?w=800',
        type: CardType.standard,
        priority: 3,
      ),
      FieldContentCard(
        id: 'crops_4',
        title: 'The Future of FARMING',
        description:
            'This presentation explores the key aspects of modern farming, focusing on sustainable practices, technology-driven solutions, and the role of technology and farming in economic and social impacts.',
        imageUrl:
            'https://images.unsplash.com/photo-1625246333195-78d9c38ad449?w=800',
        type: CardType.imageBackground,
        priority: 2,
      ),
      FieldContentCard(
        id: 'crops_5',
        title: 'Welcome to Our Farm',
        description:
            'Begin your journey where every ingredient is grown with care and respect for nature.',
        imageUrl:
            'https://images.unsplash.com/photo-1615485500834-bc10199bc727?w=800',
        type: CardType.imageBackground,
        priority: 1,
      ),
    ];
  }

  static List<FieldContentCard> _getDefaultAnimalsContent() {
    return [
      FieldContentCard(
        id: 'animals_1',
        title: 'Sheep Farming',
        description:
            'Sheep are raised for their wool, meat, and milk. They are gentle animals that thrive in various climates.',
        imageUrl:
            'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=800',
        type: CardType.standard,
        priority: 6,
      ),
      FieldContentCard(
        id: 'animals_2',
        title: 'Goat Rearing',
        description:
            'Goats are versatile farm animals known for their milk, meat, and ability to adapt to different environments.',
        imageUrl:
            'https://images.unsplash.com/photo-1594629474084-b3a1e2f7c1e9?w=800',
        type: CardType.standard,
        priority: 5,
      ),
      FieldContentCard(
        id: 'animals_3',
        title: 'Agriculture\nPresentation',
        description:
            'Let\'s dive into the world of farming and learn about the different crops, animals, and techniques used in agriculture.',
        imageUrl:
            'https://images.unsplash.com/photo-1548550023-2bdb3c5beed7?w=800',
        type: CardType.imageBackground,
        priority: 4,
      ),
      FieldContentCard(
        id: 'animals_4',
        title: 'The\nLivestock\nIndustry',
        description: 'AGROWAN INDUSTRIES',
        imageUrl:
            'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=800',
        type: CardType.featured,
        priority: 3,
      ),
      FieldContentCard(
        id: 'animals_5',
        title: 'Agriculture\nTechnology',
        description: 'Discover how technology is transforming modern farming',
        imageUrl:
            'https://images.unsplash.com/photo-1500595046743-cd271d694d30?w=800',
        type: CardType.imageBackground,
        priority: 2,
      ),
      FieldContentCard(
        id: 'animals_6',
        title: 'Dairy Farm',
        description:
            'Grow your dairy business with our\nfresh and organic dairy products',
        imageUrl:
            'https://images.unsplash.com/photo-1516467508483-a7212febe31a?w=800',
        tag: 'Free',
        type: CardType.featured,
        priority: 1,
      ),
    ];
  }

  static List<FieldContentCard> _getDefaultPoultryContent() {
    return [
      FieldContentCard(
        id: 'poultry_1',
        title: 'AGRICULTURE',
        description:
            'Agri-tech, or agricultural technology, is a term evolving field that blends traditional farming with innovations such as artificial intelligence, biotechnology, and robotics.',
        imageUrl:
            'https://images.unsplash.com/photo-1548550023-2bdb3c5beed7?w=800',
        type: CardType.imageBackground,
        priority: 7,
      ),
      FieldContentCard(
        id: 'poultry_2',
        title: 'FARM',
        description: 'Animal Husbandry Product Processing',
        imageUrl:
            'https://images.unsplash.com/photo-1612170153139-6f881ff067e0?w=800',
        type: CardType.featured,
        priority: 6,
      ),
      FieldContentCard(
        id: 'poultry_3',
        title: 'FARMING',
        description: 'ORGANIC',
        imageUrl:
            'https://images.unsplash.com/photo-1568526381923-caf3fd520382?w=800',
        tag: 'ORGANIC',
        type: CardType.featured,
        priority: 5,
      ),
      FieldContentCard(
        id: 'poultry_4',
        title: 'Living\nFarm Dream',
        description: '',
        imageUrl:
            'https://images.unsplash.com/photo-1563281577-a7be47e20db9?w=800',
        type: CardType.standard,
        priority: 4,
      ),
      FieldContentCard(
        id: 'poultry_5',
        title: 'Modern\nAgriculture',
        description:
            'Agri-tech is a start-up that is using technology to improve farming',
        imageUrl:
            'https://images.unsplash.com/photo-1548550023-2bdb3c5beed7?w=800',
        type: CardType.imageBackground,
        priority: 3,
      ),
      FieldContentCard(
        id: 'poultry_6',
        title: 'SMART\nFARMING',
        description:
            'the Future of Agriculture|20|EXHIBITION HALL|15 NOVEMBER 2025|JAKARTA, INDONESIA',
        type: CardType.featured,
        priority: 2,
      ),
      FieldContentCard(
        id: 'poultry_7',
        title: 'PRACTICAL\nFARMING GUIDE',
        description:
            'This presentation explores practical farming ideas, techniques and tips for farmers who want to improve their farming practices.',
        imageUrl:
            'https://images.unsplash.com/photo-1444464666168-49d633b86797?w=800',
        type: CardType.standard,
        priority: 1,
      ),
    ];
  }
}
