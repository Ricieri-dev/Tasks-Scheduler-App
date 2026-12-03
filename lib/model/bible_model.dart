

class Bible {
  final String book;
  final String chapter;
  final String verse;

  Bible({
    required this.book,
    required this.chapter,
    required this.verse
  });

  Map<String,String> toMap() {
    return{
    "book":book,
    "chapter":chapter,
    "verse":verse
    };
  }

  factory Bible.fromMap(Map<String,dynamic> map){
      return Bible(
        book: map['book'],
        chapter: map['chapter'],
        verse: map['verse']
      );
  }
}