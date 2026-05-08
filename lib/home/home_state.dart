import 'package:todo_list_04flu/appdatabase/note.dart';

final class HomeState {}

final class HomeInitialState extends HomeState {}

final class LoadingState extends HomeState {}

final class ErrorState extends HomeState {
  ErrorState({required this.message});

  final String message;
}

final class LoadedNoteState extends HomeState {
  LoadedNoteState({required this.items});

  final List<Note> items;
}