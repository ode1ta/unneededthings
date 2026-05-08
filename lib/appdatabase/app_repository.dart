
import 'package:todo_list_04flu/appdatabase/app_database.dart';
import 'package:todo_list_04flu/appdatabase/note.dart';

abstract class AppRepository {
  List<Note> getList();
  void addNote(Note note);
}

class AppRepositoryImplementation implements AppRepository {
  final AppDatabase db;

  AppRepositoryImplementation({required this.db});

  @override
  List<Note> getList() => db.getList();

  @override
  void addNote(Note note) {
    return db.addNote(note);
  }
}
