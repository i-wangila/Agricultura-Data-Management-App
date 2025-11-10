import 'package:flutter/material.dart';

class JournalCardModel {
  final String id;
  final String title;
  final String description;
  final List<Color> gradientColors;

  const JournalCardModel({
    required this.id,
    required this.title,
    required this.description,
    required this.gradientColors,
  });
}

// Static list of journal types
final List<JournalCardModel> journalTypes = [
  const JournalCardModel(
    id: 'morning_reflection',
    title: 'Morning Reflection',
    description: 'Start your day focused and driven',
    gradientColors: [Color(0xFFF5E6D3), Color(0xFFE8D4B8)],
  ),
  const JournalCardModel(
    id: 'debrief_journal',
    title: 'Debrief Journal',
    description:
        'A Journal for cross-examining a completed task, undertaking, or event',
    gradientColors: [Color(0xFFE74C3C), Color(0xFFD35400)],
  ),
  const JournalCardModel(
    id: 'decision_analysis',
    title: 'Decision Analysis',
    description:
        'Guide that help you to make better decisions using Analytical hierarchy process',
    gradientColors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
  ),
  const JournalCardModel(
    id: 'nightly_reflection',
    title: 'Nightly Reflection',
    description: 'A healthy practice to reflect on the day before bed',
    gradientColors: [Color(0xFF1A1A1A), Color(0xFF2D2416)],
  ),
  const JournalCardModel(
    id: 'gratitude_journal',
    title: 'Gratitude Journal',
    description: 'Make a note of things you are thankful for',
    gradientColors: [Color(0xFFA8E6CF), Color(0xFF88D8B0)],
  ),
  const JournalCardModel(
    id: 'self_improvement',
    title: 'Self Improvement',
    description: 'Unlock a path to continuous improvement',
    gradientColors: [Color(0xFFFFA726), Color(0xFFFFB74D)],
  ),
  const JournalCardModel(
    id: 'year_end_reflection',
    title: 'Year End Reflection',
    description: 'Self-review',
    gradientColors: [Color(0xFFD4669C), Color(0xFFB85C8A)],
  ),
];
