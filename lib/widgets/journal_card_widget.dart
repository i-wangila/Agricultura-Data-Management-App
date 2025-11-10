import 'package:flutter/material.dart';
import '../models/journal_card_model.dart';

class JournalCard extends StatelessWidget {
  final JournalCardModel journalCard;
  final VoidCallback onTap;

  const JournalCard({
    super.key,
    required this.journalCard,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 140, maxHeight: 200),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: journalCard.gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              journalCard.title,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: _getTextColor(journalCard.gradientColors[0]),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              journalCard.description,
              style: TextStyle(
                fontSize: 14,
                color: _getTextColor(
                  journalCard.gradientColors[0],
                ).withValues(alpha: 0.9),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to determine text color based on background
  Color _getTextColor(Color backgroundColor) {
    // Calculate luminance to determine if background is light or dark
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? Colors.black87 : Colors.white;
  }
}
