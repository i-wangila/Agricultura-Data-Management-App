import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../models/field_content_models.dart';
import '../providers/field_content_provider.dart';
import '../screens/fields/edit_field_card_dialog.dart';

class PoultryWidget extends StatelessWidget {
  const PoultryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FieldContentProvider>(
      builder: (context, provider, child) {
        final cards = provider.getContent(FieldCategory.poultry);

        return Column(
          children: [
            // Top row - 3 cards with different widths
            if (cards.length >= 3)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      flex: 40,
                      child: _buildStandardCard(context, cards[0]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 35,
                      child: _buildStandardCard(context, cards[1]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 25,
                      child: _buildStandardCard(context, cards[2]),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            // Bottom row - 4 cards with different widths
            if (cards.length >= 7)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Flexible(
                      flex: 20,
                      child: _buildStandardCard(context, cards[3]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 25,
                      child: _buildStandardCard(context, cards[4]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 25,
                      child: _buildStandardCard(context, cards[5]),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 30,
                      child: _buildStandardCard(context, cards[6]),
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
                GestureDetector(
                  onTap: card.imageUrl == null
                      ? () => _showEditDialog(context, card)
                      : null,
                  child: Container(
                    height: 140,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      color: Colors.grey[200],
                    ),
                    child: card.imageUrl != null
                        ? ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                            child: _buildImage(card.imageUrl!),
                          )
                        : Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_photo_alternate,
                                  size: 32,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Add Photo',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 18,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.5),
                          padding: const EdgeInsets.all(8),
                        ),
                        onPressed: () => _showEditDialog(context, card),
                      ),
                      if (card.imageUrl != null) ...[
                        const SizedBox(width: 4),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 18,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.red.withValues(alpha: 0.6),
                            padding: const EdgeInsets.all(8),
                          ),
                          onPressed: () =>
                              _showDeleteImageDialog(context, card),
                        ),
                      ],
                    ],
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
                      card.description.split('|').first,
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

  Widget _buildImage(String imageUrl) {
    if (imageUrl.startsWith('http')) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 140,
        errorBuilder: (context, error, stackTrace) {
          return _buildImageError();
        },
      );
    } else {
      return Image.file(
        File(imageUrl),
        fit: BoxFit.cover,
        width: double.infinity,
        height: 140,
        errorBuilder: (context, error, stackTrace) {
          return _buildImageError();
        },
      );
    }
  }

  Widget _buildImageError() {
    return Container(
      width: double.infinity,
      height: 140,
      color: Colors.grey[300],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.broken_image, size: 32, color: Colors.grey[500]),
          const SizedBox(height: 4),
          Text(
            'Image not found',
            style: TextStyle(color: Colors.grey[600], fontSize: 10),
          ),
        ],
      ),
    );
  }

  void _showDeleteImageDialog(BuildContext context, FieldContentCard card) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Image'),
          content: const Text('Are you sure you want to remove this image?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _deleteCardImage(context, card);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _deleteCardImage(BuildContext context, FieldContentCard card) {
    final updatedCard = card.copyWith(imageUrl: null);
    Provider.of<FieldContentProvider>(
      context,
      listen: false,
    ).updateCard(FieldCategory.poultry, card.id, updatedCard);
  }

  void _showEditDialog(BuildContext context, FieldContentCard card) {
    showDialog(
      context: context,
      builder: (context) =>
          EditFieldCardDialog(card: card, category: FieldCategory.poultry),
    );
  }
}
