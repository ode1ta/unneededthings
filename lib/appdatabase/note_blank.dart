import 'package:flutter/material.dart';

class NoteBlankWidget extends StatefulWidget {
  NoteBlankWidget({
    super.key,
    required this.title,
    required this.id,
    required this.createdAt,
    required this.description,
    required this.isDone,
  });

  final String title;
  final int id;
  final String description;
  final DateTime createdAt;
  bool isDone;

  @override
  State<NoteBlankWidget> createState() => _NoteBlankWidgetState();
}

class _NoteBlankWidgetState extends State<NoteBlankWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 5, bottom: 5),
      child: Card(
        color: Colors.blue,
        child: Row(
          crossAxisAlignment: .center,
          children: [
            Checkbox(
              value: widget.isDone,
              fillColor: MaterialStateProperty.resolveWith(
                (states) => Colors.grey,
              ),
              onChanged: (value) {
                setState(() {
                  widget.isDone = value!;
                });
              },
            ),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 15,
                color: widget.isDone ? Colors.black : Colors.white,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                "${widget.createdAt.day}.${widget.createdAt.month}.${widget.createdAt.year}",
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}