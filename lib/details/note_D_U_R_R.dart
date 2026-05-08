import 'package:flutter/material.dart';

class NoteDURR extends StatefulWidget {
  NoteDURR({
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
  State<NoteDURR> createState() => _NoteDURRState();
}

class _NoteDURRState extends State<NoteDURR> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        
      ),
    );
  }
}