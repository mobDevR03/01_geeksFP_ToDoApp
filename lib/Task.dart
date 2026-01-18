// ignore_for_file: file_names

class Task {
  final String id;
  final String title;
  bool isDone;

  Task({required this.title, required this.id, this.isDone = false});
}
