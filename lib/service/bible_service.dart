import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:task_schedule/model/bible_model.dart';

const String bibleTranslation = 'BSB';

Future<Bible?> getBiblePassage({
  required String book,
  required int chapter,
  required int startVerse,
  required int endVerse,
}) async {
  final url = Uri.parse(
    'https://bible.helloao.org/api/'
    '$bibleTranslation/$book/$chapter.json',
  );

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      final List<dynamic> contents = data['chapter']['content'];

      // Filter the requested verses
      final verses = contents.where((item) {
        return item['type'] == 'verse' &&
            item['number'] >= startVerse &&
            item['number'] <= endVerse;
      }).toList();

      if (verses.isEmpty) return null;

      // Extract and combine verse contents
      final String text = verses
          .map((verse) {
            final content = verse['content'] as List;

            // Items are plain strings or objects like
            // {"text": ..., "wordsOfJesus": true} / {"text": ..., "poem": 1};
            // footnote markers ({"noteId": n}) have no text and are skipped.
            final verseText = content
                .map((item) {
                  if (item is String) return item;
                  if (item is Map && item['text'] is String)
                    return item['text'] as String;
                  return null;
                })
                .whereType<String>()
                .join(' ');

            return '${verse['number']}. $verseText';
          })
          .join('\n');

      return Bible.fromMap({
        'book': data['book']['name'],
        'chapter': data['chapter']['number'].toString(),
        'verse': text,
      });
    }

    print('HTTP ERROR: ${response.statusCode}');
  } catch (e) {
    print('Bible API Error: $e');
  }

  return null;
}
