class TodoModel {
  String id;
  String title;
  String description;
  bool isCompleted;

  TodoModel({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
  });
  factory TodoModel.fromMap(String id,Map<String,dynamic> map){
    return TodoModel(
        id: id,
        title: map['title'] ?? '',
        description: map['description'] ?? '',
        isCompleted: map['isCompleted'] ?? false
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
    };
  }
}
