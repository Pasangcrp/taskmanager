class Task {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime timestamp;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.timestamp,
  });

  factory Task.fromMap(Map<String, dynamic> data, String documentId) {
    return Task(
      id: documentId,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'],
      timestamp: (data['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'timestamp': timestamp,
    };
  }
}
