class Task {
  final String id;
  final String title;
  final String? description;
  final String status;
  final String priority;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    required this.priority,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      status: json['status'],
      priority: json['priority'],
    );
  }
}
