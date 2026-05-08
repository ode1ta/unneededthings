import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import 'package:todo_list_04flu/appdatabase/app_database.dart';
import 'package:todo_list_04flu/appdatabase/note.dart';
import 'package:todo_list_04flu/home/home_view_model.dart';

class AddPage extends StatefulWidget {
  final AppDatabase db;

  const AddPage({super.key, required this.db});

  @override
  State<StatefulWidget> createState() => _AddPage();
}

class _AddPage extends State<AddPage> {
  late Timer _timer;
  int id = 0;
  final TextEditingController _textEditingTitleController = TextEditingController();
  final TextEditingController _textEditingSecondController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final date = DateTime.now();
      print("${date.minute}: ${date.second}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Добавить задачу")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _textEditingTitleController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Введите название задачи',
              ),
            ),
            TextField(
              controller: _textEditingSecondController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Введите свои планы на эту задачу',
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  id++;
                  print(widget.db.noteList);
                  setState(() {
                    _saveUpdatedTodoList(id: id);
                  });
                },
                child: const Text(
                  "Сохранить",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveUpdatedTodoList({required int id}) {
    context.read<HomeViewModel>().addTodo(
      Note(
        id: id,
        title: _textEditingTitleController.text,
        createdAt: DateTime.now(),
        description: _textEditingSecondController.text,
        isDone: false,
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    _timer.cancel();
    _textEditingTitleController.dispose();
    _textEditingSecondController.dispose();
    super.dispose();
  }
}