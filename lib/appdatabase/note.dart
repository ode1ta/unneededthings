class Note {
  int id;
  final String title;
  final DateTime createdAt;
  final String description;
  bool isDone;

  Note({
    this.id = 0,
    required this.title,
    required this.createdAt,
    required this.description,
    required this.isDone
  });
}