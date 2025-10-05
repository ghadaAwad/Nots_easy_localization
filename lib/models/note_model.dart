class Note {
  String id;
  String title;
  String content;
  DateTime dateTime;
  int colorValue;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.colorValue,
    required this.dateTime,
  });
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'colorValue': colorValue,
    'dateTime': dateTime.toIso8601String(),
  };
  factory Note.fromJson(Map<String, dynamic> json) {
    if (json.isEmpty || json['id'] == null) {
      throw Exception('Invalid Note data');
    }
    return Note(
      id: json['id'],
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      colorValue: json['colorValue'] ?? 0,
      dateTime: json['dateTime'] != null
          ? DateTime.parse(
              json['dateTime'],
            ) // 🟢 نرجع نحوله من String إلى DateTime
          : DateTime.now(),
    );
  }
}
