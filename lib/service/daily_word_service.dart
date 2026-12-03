import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:task_schedule/model/bible_model.dart';
import 'package:task_schedule/model/daily_passage_model.dart';
import 'package:task_schedule/service/bible_service.dart';

class DailyWord {
  final String reference;
  final String context;
  final Bible bible;

  DailyWord({
    required this.reference,
    required this.context,
    required this.bible,
  });
}

class DailyWordService {
  static const String _assetPath = 'lib/assets/daily_words.json';

  List<DailyPassage>? _passages;

  Future<List<DailyPassage>> _loadPassages() async {
    if (_passages != null) return _passages!;
    final raw = await rootBundle.loadString(_assetPath);
    final data = jsonDecode(raw) as Map<String, dynamic>;
    _passages = (data['passages'] as List)
        .map((p) => DailyPassage.fromMap(p as Map<String, dynamic>))
        .toList();
    return _passages!;
  }

  /// Picks one passage per day (rotating by day of year) and fetches its text.
  Future<DailyWord?> getDailyWord([DateTime? date]) async {
    final passages = await _loadPassages();
    if (passages.isEmpty) return null;

    final day = date ?? DateTime.now();
    final dayOfYear = day.difference(DateTime(day.year)).inDays;
    final passage = passages[dayOfYear % passages.length];

    final bible = await getBiblePassage(
      book: passage.book,
      chapter: passage.chapter,
      startVerse: passage.startVerse,
      endVerse: passage.endVerse,
    );
    if (bible == null) return null;

    return DailyWord(
      reference: passage.reference,
      context: passage.context,
      bible: bible,
    );
  }
}
