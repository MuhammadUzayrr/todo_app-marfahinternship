class Task {
  String id;
  String title;
  String description;
  DateTime dueDate;
  String priority;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() => {
    'id': id ,
    'title': title,
    'description': description,
    'dueDate': dueDate.toIso8601String(),
    'priority': priority,
    'isCompleted': isCompleted,
  };

  factory Task.fromMap(Map<String, dynamic> map) => Task(
    id: map['id'],
    title: map['title'],
    description: map['description'],
    dueDate: DateTime.parse(map['dueDate']),
    priority: map['priority'],
    isCompleted: map['isCompleted'],
  );
}
