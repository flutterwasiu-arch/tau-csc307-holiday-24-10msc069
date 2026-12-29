class Note {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool isPinned;
  final bool isDone;

  const Note({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    this.isPinned = false,
    this.isDone = false,
  });

  Note copyWith({
    String? title,
    String? body,
    DateTime? timestamp,
    bool? isPinned,
    bool? isDone,
  }) {
    return Note(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      timestamp: timestamp ?? this.timestamp,
      isPinned: isPinned ?? this.isPinned,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'timestamp': timestamp.toIso8601String(),
        'isPinned': isPinned,
        'isDone': isDone,
      };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
        id: json['id'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        isPinned: json['isPinned'] as bool? ?? false,
        isDone: json['isDone'] as bool? ?? false,
      );
}