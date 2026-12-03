import 'package:flutter/material.dart';
import 'package:task_schedule/service/daily_word_service.dart';

class VersiculoWidget extends StatefulWidget {
  const VersiculoWidget({super.key});

  @override
  State<VersiculoWidget> createState() => _VersiculoWidgetState();
}

class _VersiculoWidgetState extends State<VersiculoWidget> {
  final _service = DailyWordService();
  late final Future<DailyWord?> _dailyWord;

  @override
  void initState() {
    super.initState();
    // Fetched once; build() can run many times.
    _dailyWord = _service.getDailyWord();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DailyWord?>(
      future: _dailyWord,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError || snapshot.data == null) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Não foi possível carregar o versículo.'),
          );
        }

        final word = snapshot.data!;

        return SizedBox(
          width: double.infinity,
          child: Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    word.reference,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    word.context,
                    style: const TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    word.bible.verse,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
