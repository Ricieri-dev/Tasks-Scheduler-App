class DailyPassage{
  final int id;
  final String book;
  final int chapter;
  final int startVerse;
  final int endVerse;
  final String reference;
  final List<String> themes;
  final String context;

  DailyPassage({
    required this.id,
    required this.book,
    required this.chapter,
    required this.startVerse,
    required this.endVerse,
    required this.reference,
    required this.themes,
    required this.context
  });

  factory DailyPassage.fromMap(Map<String,dynamic> map){
    return DailyPassage(
      id: map['id'],
      book: map ['book'],
      chapter: map['chapter'], 
      startVerse: map['startVerse'],
      endVerse: map['endVerse'], 
      reference:map['reference'], 
      themes: List<String>.from(map['themes']),
       context: map['context'],
      );

  }


}