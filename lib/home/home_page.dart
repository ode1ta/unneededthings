import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_04flu/add/add_page.dart';
import 'package:todo_list_04flu/appdatabase/app_database.dart';
import 'package:todo_list_04flu/appdatabase/app_repository.dart';
import 'package:todo_list_04flu/appdatabase/note_blank.dart';
import 'package:todo_list_04flu/home/home_state.dart';
import 'package:todo_list_04flu/home/home_view_model.dart';
import 'package:todo_list_04flu/settings/setting_page.dart';


class MyHomePage extends StatefulWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  const MyHomePage({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final AppDatabase db;
  late final HomeViewModel vm;

  @override
  void initState() {
    super.initState();
    db = AppDatabase();
    final repo = AppRepositoryImplementation(db: db);
    vm = HomeViewModel(repo: repo)..getList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: vm,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Note'),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingsPage(
                      toggleTheme: widget.toggleTheme,
                      isDark: widget.isDark,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<HomeViewModel, HomeState>(
          builder: (context, state) {
            if (state is LoadingState) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ErrorState) {
              return Center(child: Text(state.message));
            }
            if (state is LoadedNoteState) {
              return Column(
                children: [
                  Expanded(
                    child: state.items.isEmpty
                        ? const Center(child: Text("Список задач пуст"))
                        : ListView.builder(
                            itemCount: state.items.length,
                            itemBuilder: (context, index) {
                              final note = state.items[index];
                              return NoteBlankWidget(
                                title: note.title,
                                id: note.id,
                                isDone: note.isDone,
                                createdAt: note.createdAt,
                                description: note.description,
                              );
                            },
                          ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: GestureDetector(
                      onTap: () => _navigateToAddPage(context),
                      child: Card(
                        color: Colors.blue,
                        child: const Padding(
                          padding: EdgeInsets.all(16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                "Добавить задачу",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _navigateToAddPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: vm,
          child: AddPage(db: db),
        ),
      ),
    );
  }
}