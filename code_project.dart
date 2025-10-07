class CodeProject {
  final String id;
  final String name;
  final String language;
  final String prompt;
  final String generatedContent;
  final DateTime createdAt;

  CodeProject({
    required this.id,
    required this.name,
    required this.language,
    required this.prompt,
    required this.generatedContent,
    required this.createdAt,
  });

  factory CodeProject.fromMap(Map<String, dynamic> map) {
    return CodeProject(
      id: map['id'] as String,
      name: map['name'] as String,
      language: map['language'] as String,
      prompt: map['prompt'] as String,
      generatedContent: map['generatedContent'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'language': language,
      'prompt': prompt,
      'generatedContent': generatedContent,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}