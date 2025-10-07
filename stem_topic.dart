class StemTopic {
  final String id;
  final String title;
  final String description;
  final String difficulty;

  StemTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
  });

  factory StemTopic.fromMap(Map<String, dynamic> map) {
    return StemTopic(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      difficulty: map['difficulty'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'difficulty': difficulty,
    };
  }
}