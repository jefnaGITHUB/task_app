class Task {
  String title;
  String? description;
  bool isDone;

  Task({
    required this.title,
    this.description,
    this.isDone = false,
  });

  // Convert Task -> Map for storage
  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'isDone': isDone,
  };

  // Convert Map -> Task for retrieval
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      description: json['description'],
      isDone: json['isDone'],
    );
  }
}
