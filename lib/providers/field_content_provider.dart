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
        title: 'Rice Field',
        description:
            'Premium Basmati rice cultivation. Wet season crop requiring flooded fields. Field size: 2.5 hectares. High yield variety with excellent grain quality.',
        type: CardType.imageBackground,
        tag: '2.5 ha',
        priority: 5,
      ),
      FieldContentCard(
        id: 'crops_2',
        title: 'Carrot Field',
        description:
            'Organic carrot cultivation using natural fertilizers. Cool season root vegetable. Field size: 1.8 hectares. Rich in beta-carotene and vitamins.',
        tag: '1.8 ha',
        type: CardType.featured,
        priority: 4,
      ),
      FieldContentCard(
        id: 'crops_3',
        title: 'Tomatoes Field',
        description:
            'Hybrid tomato varieties for fresh market. Warm season crop with drip irrigation. Field size: 3.2 hectares. High productivity with disease resistance.',
        type: CardType.standard,
        tag: '3.2 ha',
        priority: 3,
      ),
      FieldContentCard(
        id: 'crops_4',
        title: 'Maize Field',
        description:
            'Modern maize cultivation with precision farming techniques. Main season cereal crop. Field size: 4.7 hectares. High-yielding hybrid varieties for grain production.',
        type: CardType.imageBackground,
        tag: '4.7 ha',
        priority: 2,
      ),
      FieldContentCard(
        id: 'crops_5',
        title: 'Wheat Field',
        description:
            'Winter wheat cultivation for flour production. Cool season cereal crop. Field size: 6.1 hectares. Drought-resistant varieties with excellent baking quality.',
        type: CardType.imageBackground,
        tag: '6.1 ha',
        priority: 1,
      ),
    ];
  }

  static List<FieldContentCard> _getDefaultAnimalsContent() {
    return [
      FieldContentCard(
        id: 'animals_1',
        title: 'Sheep Field',
        description:
            'Dorper and Merino sheep breeds for wool and meat production. Grazing area: 3.5 hectares. 120 head capacity with rotational grazing system.',
        type: CardType.standard,
        tag: '3.5 ha',
        priority: 6,
      ),
      FieldContentCard(
        id: 'animals_2',
        title: 'Cattle Field',
        description:
            'Holstein and Jersey dairy cattle for milk production. Pasture area: 8.2 hectares. 45 head capacity with modern milking facilities.',
        type: CardType.featured,
        tag: '8.2 ha',
        priority: 5,
      ),
      FieldContentCard(
        id: 'animals_3',
        title: 'Pig Field',
        description:
            'Large White and Landrace pigs for pork production. Housing area: 2.1 hectares. 80 head capacity with climate-controlled facilities.',
        type: CardType.imageBackground,
        tag: '2.1 ha',
        priority: 4,
      ),
      FieldContentCard(
        id: 'animals_4',
        title: 'Horses Field',
        description:
            'Arabian and Thoroughbred horses for riding and breeding. Paddock area: 5.7 hectares. 12 head capacity with stable facilities.',
        type: CardType.featured,
        tag: '5.7 ha',
        priority: 3,
      ),
      FieldContentCard(
        id: 'animals_5',
        title: 'Goat Field',
        description:
            'Boer and Saanen goats for meat and milk production. Grazing area: 2.8 hectares. 95 head capacity with shelter facilities.',
        type: CardType.imageBackground,
        tag: '2.8 ha',
        priority: 2,
      ),
      FieldContentCard(
        id: 'animals_6',
        title: 'Rabbit Field',
        description:
            'New Zealand White and Californian rabbits for meat production. Housing area: 0.9 hectares. 200 head capacity with hutch systems.',
        tag: '0.9 ha',
        type: CardType.standard,
        priority: 1,
      ),
    ];
  }

  static List<FieldContentCard> _getDefaultPoultryContent() {
    return [
      FieldContentCard(
        id: 'poultry_1',
        title: 'Chicken',
        description:
            'Rhode Island Red and Leghorn chickens for egg and meat production. Housing area: 850 square meters. 500 bird capacity with automated feeding systems.',
        type: CardType.imageBackground,
        tag: '850 m²',
        priority: 7,
      ),
      FieldContentCard(
        id: 'poultry_2',
        title: 'Pigeons',
        description:
            'Racing and utility pigeons for breeding and sport. Loft area: 120 square meters. 200 pair capacity with flight training facilities.',
        type: CardType.featured,
        tag: '120 m²',
        priority: 6,
      ),
      FieldContentCard(
        id: 'poultry_3',
        title: 'Turkey',
        description:
            'Bronze and White turkey breeds for meat production. Housing area: 650 square meters. 150 bird capacity with outdoor access.',
        tag: '650 m²',
        type: CardType.featured,
        priority: 5,
      ),
      FieldContentCard(
        id: 'poultry_4',
        title: 'Duck',
        description:
            'Pekin and Khaki Campbell ducks for eggs and meat. Pond area: 400 square meters. 180 bird capacity with water access facilities.',
        type: CardType.standard,
        tag: '400 m²',
        priority: 4,
      ),
      FieldContentCard(
        id: 'poultry_5',
        title: 'Guinea Fowls',
        description:
            'Pearl and White guinea fowls for pest control and meat. Free-range area: 300 square meters. 100 bird capacity with roosting facilities.',
        type: CardType.imageBackground,
        tag: '300 m²',
        priority: 3,
      ),
      FieldContentCard(
        id: 'poultry_6',
        title: 'Quails',
        description:
            'Japanese and Bobwhite quails for eggs and meat production. Housing area: 180 square meters. 400 bird capacity with specialized cages.',
        type: CardType.featured,
        tag: '180 m²',
        priority: 2,
      ),
      FieldContentCard(
        id: 'poultry_7',
        title: 'Ornamental Birds',
        description:
            'Peacocks, pheasants, and exotic birds for breeding and display. Aviary area: 250 square meters. 30 bird capacity with specialized habitats.',
        type: CardType.standard,
        tag: '250 m²',
        priority: 1,
      ),
    ];
  }
}
