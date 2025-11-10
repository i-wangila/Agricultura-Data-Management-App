import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/field_content_models.dart';
import '../providers/field_content_provider.dart';
import '../screens/fields/edit_field_card_dialog.dart';

class AnimalsWidget extends StatelessWidget {
  const AnimalsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FieldContentProvider>(
      builder: (context, provider, child) {
        final cards = provider.getContent(FieldCategory.animals);

        return Column(
          children: [
            // Top row - 3 cards with different widths
            if (cards.length >= 3)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      flex: 25,
                      child: _buildStandardCard(context, cards[0]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 25,
                      child: _buildStandardCard(context, cards[1]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 50,
                      child: _buildStandardCard(context, cards[2]),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            // Bottom row - 3 cards with different widths
            if (cards.length >= 6)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      flex: 40,
                      child: _buildStandardCard(context, cards[3]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 30,
                      child: _buildStandardCard(context, cards[4]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 30,
                      child: _buildStandardCard(context, cards[5]),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildStandardCard(BuildContext context, FieldContentCard card) {
    return GestureDetector(
      onLongPress: () => _showEditDialog(context, card),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    image: card.imageUrl != null
                        ? DecorationImage(
                            image: NetworkImage(card.imageUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                    color: Colors.grey[300],
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white, size: 18),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.5),
                      padding: const EdgeInsets.all(8),
                    ),
                    onPressed: () => _showEditDialog(context, card),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (card.description.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      card.description,
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (card.tag != null) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        card.tag!,
                        style: const TextStyle(
                          fontSize: 9,
                          color: Color(0xFF4CAF50),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, FieldContentCard card) {
    showDialog(
      context: context,
      builder: (context) =>
          EditFieldCardDialog(card: card, category: FieldCategory.animals),
    );
  }
}
