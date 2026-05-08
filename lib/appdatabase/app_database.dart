
import 'package:todo_list_04flu/appdatabase/note.dart';

class AppDatabase {
  List<Note> noteList = [

  ];

  List<Note> getList() {
    return noteList;
  }

  void addNote(Note note) {
    noteList.add(note);
  }
}