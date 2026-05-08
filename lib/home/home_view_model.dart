import 'package:flutter/material.dart';
import 'package:todo_list_04flu/appdatabase/app_repository.dart';
import 'package:todo_list_04flu/appdatabase/note.dart';
import 'package:todo_list_04flu/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class HomeViewModel extends Cubit<HomeState> {
  final AppRepository repo;

  HomeViewModel({required this.repo}) : super(HomeInitialState());

  Future<void> getList() async {
    emit(LoadingState());
    try {
      final items = repo.getList();
      emit(LoadedNoteState(items: items));
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }

  void addTodo(Note note) async {
    print("=== addNote called: ${note.title}");
    try {
      repo.addNote(note);
      print("=== repo.addTodo done, calling getList");
      await getList();
      print("=== getList done");
    } catch (e) {
      print("=== error: $e");
      emit(ErrorState(message: e.toString()));
    }
  }
}