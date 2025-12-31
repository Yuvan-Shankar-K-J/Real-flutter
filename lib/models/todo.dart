class Todo {
  String id;
  String title;
  bool isCompleted;
  DateTime createdAt;

  Todo({
    required this.id,
    required this.title,
    this.isCompleted = false,
  }) : createdAt = DateTime.now();

  Todo.withCreatedAt({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
  });

  void toggleComplete() {
    isCompleted = !isCompleted;
  }
}
