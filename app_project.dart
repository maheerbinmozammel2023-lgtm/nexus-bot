class AppProject {
  final String id;
  final String appName;
  final String featuresDescription;
  final String mockupImageUrl;
  final String downloadUrl;
  final DateTime createdAt;

  AppProject({
    required this.id,
    required this.appName,
    required this.featuresDescription,
    required this.mockupImageUrl,
    required this.downloadUrl,
    required this.createdAt,
  });

  factory AppProject.fromMap(Map<String, dynamic> map) {
    return AppProject(
      id: map['id'] as String,
      appName: map['appName'] as String,
      featuresDescription: map['featuresDescription'] as String,
      mockupImageUrl: map['mockupImageUrl'] as String,
      downloadUrl: map['downloadUrl'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'appName': appName,
      'featuresDescription': featuresDescription,
      'mockupImageUrl': mockupImageUrl,
      'downloadUrl': downloadUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}